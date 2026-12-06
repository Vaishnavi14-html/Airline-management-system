// Basic form validation and UI helpers
function validateLogin() {
  const username = document.getElementById('loginUsername').value.trim();
  const password = document.getElementById('loginPassword').value.trim();
  if (!username || !password) {
    alert('Please enter both username and password.');
    return false;
  }
  return true;
}

function validateRegister() {
  const username = document.getElementById('registerUsername').value.trim();
  const password = document.getElementById('registerPassword').value.trim();
  const fullName = document.getElementById('registerFullName').value.trim();
  const email = document.getElementById('registerEmail').value.trim();
  if (!username || !password || !fullName || !email) {
    alert('Please fill in all required registration fields.');
    return false;
  }
  return true;
}

function validateSearch() {
  const origin = document.getElementById('origin').value;
  const destination = document.getElementById('destination').value;
  const departure = document.getElementById('departure_date').value;
  if (!origin || !destination || !departure) {
    alert('Please choose origin, destination, and travel date.');
    return false;
  }
  if (origin === destination) {
    alert('Origin and destination cannot be the same.');
    return false;
  }
  return true;
}

function validateBooking() {
  const name = document.getElementById('passengerName').value.trim();
  const email = document.getElementById('passengerEmail').value.trim();
  const phone = document.getElementById('passengerPhone').value.trim();
  if (!name || !email || !phone) {
    alert('Please provide passenger details before booking.');
    return false;
  }
  return true;
}

function setSeat(seat) {
  const seatField = document.getElementById('seatNumber');
  if (seatField) {
    seatField.value = seat;
  }
}
