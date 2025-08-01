/*function encryptNumber(num) {
  var base64 = btoa(num.toString());
  return base64;
}*/

// 使用 Base64 解码对加密后的字符串进行解密
/*function decryptNumber(encryptedNum) {
  var numStr = atob(encryptedNum);
  return Number(numStr);
}*/
function encryptNumber(num) {
  var base64 = btoa(num.toString())+ 'CC' + Math.random();
  return base64;
}

// 使用 Base64 解码对加密后的字符串进行解密
function decryptNumber(encryptedNum) {
  encryptedNum = encryptedNum.split('CC')
  var numStr = atob(encryptedNum[0]);
  return Number(numStr);
}
/*
// 使用 CryptoJS 库对数字进行加密
function encryptNumber(num) {
  var encrypted = CryptoJS.AES.encrypt(num.toString(), "salt").toString();
  return encrypted;
}

// 使用 CryptoJS 库对加密后的数据进行解密
function decryptNumber(encryptedNum) {
  var decrypted = CryptoJS.AES.decrypt(encryptedNum, "salt").toString(CryptoJS.enc.Utf8);
  return Number(decrypted);
}*/
