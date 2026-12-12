import { readFile } from 'node:fs/promises';

const API_KEY = 'AIzaSyBnbTU_-rEO_Hi0hFrRFwdZAMZB3EMV6oM';
const PROJECT = 'bakulkandang-3840c';
const BUCKET = 'bakulkandang-3840c.firebasestorage.app';
const ASSETS = new URL('../assets/images/', import.meta.url);
const UPLOAD = process.argv.includes('--upload');
const email = process.env.FB_EMAIL;
const password = process.env.FB_PASSWORD;

if (!email || !password) {
  throw new Error('Set FB_EMAIL and FB_PASSWORD before running this script.');
}

const authRes = await fetch(`https://identitytoolkit.googleapis.com/v1/accounts:signInWithPassword?key=${API_KEY}`, {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    email,
    password,
    returnSecureToken: true,
  }),
});
if (!authRes.ok) throw new Error(`auth ${authRes.status}: ${await authRes.text()}`);
const { idToken, localId } = await authRes.json();

const items = [
  { id: 'sapi-limousin', file: 'sapi_limousin.png', jenis: 'Sapi', nama: 'Sapi Limousin Jantan Super', harga: 26500000, bobot: '540 kg', usia: '2,5 Thn', peternak: 'Barokah Farm', jarak: '12 km' },
  { id: 'kambing-pe', file: 'kambing_pe.png', jenis: 'Kambing', nama: 'Kambing PE Ras Kaligesing', harga: 3850000, bobot: '68 kg', usia: '1,5 Tahun', peternak: 'Pak Hadi', jarak: '8 km' },
  { id: 'domba-garut', file: 'domba_garut.png', jenis: 'Domba', nama: 'Domba Garut Peternak Tanduk', harga: 5200000, bobot: '62 kg', usia: '2 Tahun', peternak: 'Kang Asep', jarak: '15 km' },
  { id: 'ayam-kampung', file: 'ayam_kampung.png', jenis: 'Unggas', nama: 'Ayam Kampung Super (KUB)', harga: 650000, bobot: '1,2 kg', usia: '3,5 Bulan', peternak: 'Bu Rini', jarak: '5 km' },
];

async function upload(file) {
  const name = `listings/${file}`;
  const bytes = await readFile(new URL(file, ASSETS));
  const res = await fetch(`https://firebasestorage.googleapis.com/v0/b/${BUCKET}/o?uploadType=media&name=${encodeURIComponent(name)}`, {
    method: 'POST',
    headers: { Authorization: `Bearer ${idToken}`, 'Content-Type': 'image/png' },
    body: bytes,
  });
  const body = await res.json();
  if (!res.ok) throw new Error(`upload ${file} ${res.status}: ${JSON.stringify(body)}`);
  const token = body.downloadTokens?.split(',')[0];
  if (!token) throw new Error(`no download token for ${file}`);
  return `https://firebasestorage.googleapis.com/v0/b/${BUCKET}/o/${encodeURIComponent(name)}?alt=media&token=${token}`;
}

for (const item of items) {
  const image = UPLOAD ? await upload(item.file) : `assets/images/${item.file}`;
  const fields = {
    peternakId: { stringValue: localId },
    nama: { stringValue: item.nama },
    jenis: { stringValue: item.jenis },
    harga: { integerValue: String(item.harga) },
    bobot: { stringValue: item.bobot },
    usia: { stringValue: item.usia },
    peternak: { stringValue: item.peternak },
    jarak: { stringValue: item.jarak },
    image: { stringValue: image },
    verified: { booleanValue: true },
    createdAt: { timestampValue: new Date().toISOString() },
  };
  const res = await fetch(`https://firestore.googleapis.com/v1/projects/${PROJECT}/databases/(default)/documents/listings/${item.id}`, {
    method: 'PATCH',
    headers: { Authorization: `Bearer ${idToken}`, 'Content-Type': 'application/json' },
    body: JSON.stringify({ fields }),
  });
  if (!res.ok) throw new Error(`firestore ${item.id} ${res.status}: ${await res.text()}`);
  console.log('seeded', item.id, '->', image);
}

const check = await fetch(`https://firestore.googleapis.com/v1/projects/${PROJECT}/databases/(default)/documents/listings?pageSize=10`, {
  headers: { Authorization: `Bearer ${idToken}` },
});
console.log('read status', check.status);
const json = await check.json();
console.log('docs:', (json.documents || []).map((d) => d.name.split('/').pop()).join(', '));
