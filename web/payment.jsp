<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page
	import="com.subhash.service.impl.*, com.subhash.service.*,com.subhash.beans.*,java.util.*,javax.servlet.ServletOutputStream,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<title>Secure Payments - Ellison Electronics</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
<link rel="stylesheet" href="css/changes.css">
<link rel="stylesheet" href="css/payment.css">
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script
	src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
</head>
<body style="background-color: #f1f5f9;">

	<%
	/* Checking the user credentials */
	String userName = (String) session.getAttribute("username");
	String password = (String) session.getAttribute("password");

	if (userName == null || password == null) {
		response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
		return;
	}

	String sAmount = request.getParameter("amount");
	double amount = 0;
	if (sAmount != null) {
		amount = Double.parseDouble(sAmount);
	}
	%>

	<jsp:include page="header.jsp" />

	<div class="container">
		<div class="payment-section">
			<div class="checkout-container">
				<!-- Sidebar for Payment Tabs -->
				<div class="payment-methods-sidebar">
					<h4>Payment Methods</h4>
					<button type="button" class="payment-tab-btn active" onclick="switchTab(event, 'card-payment')">
						<i class="fa fa-credit-card"></i> Credit / Debit Card
					</button>
					<button type="button" class="payment-tab-btn" onclick="switchTab(event, 'upi-payment')">
						<i class="fa fa-mobile" style="font-size: 24px;"></i> UPI / QR Code
					</button>
					<button type="button" class="payment-tab-btn" onclick="switchTab(event, 'net-banking')">
						<i class="fa fa-bank"></i> Net Banking
					</button>
					<button type="button" class="payment-tab-btn" onclick="switchTab(event, 'mobile-wallets')">
						<i class="fa fa-google-wallet"></i> Mobile Wallets
					</button>
					<button type="button" class="payment-tab-btn" onclick="switchTab(event, 'cod-payment')">
						<i class="fa fa-money"></i> Cash on Delivery (COD)
					</button>
				</div>

				<!-- Details Area -->
				<div class="payment-details-area">
					<h3>Checkout Payment</h3>
					<p class="subtitle">Complete your transaction securely. Total Payable Amount: <strong>Rs <%=amount%></strong></p>

					<!-- Hidden Submission Form -->
					<form id="secure-payment-form" action="./OrderServlet" method="post">
						<input type="hidden" name="amount" value="<%=amount%>">
						
						<!-- 1. Card Payment Panel -->
						<div id="card-payment" class="payment-panel active">
							<!-- Card Visual Preview -->
							<div class="card-wrapper">
								<div class="card-container" id="virtual-card">
									<div class="card-front">
										<div class="card-logo" id="card-brand-logo">VISA</div>
										<div class="card-chip"></div>
										<div class="card-number-display" id="card-num-preview">•••• •••• •••• ••••</div>
										<div class="card-details-row">
											<div>
												<div class="card-label">Card Holder</div>
												<div class="card-value" id="card-holder-preview">Your Name</div>
											</div>
											<div>
												<div class="card-label">Expires</div>
												<div class="card-value" id="card-expiry-preview">MM/YY</div>
											</div>
										</div>
									</div>
									<div class="card-back">
										<div class="card-magnetic-strip"></div>
										<div class="card-signature-panel">
											<div class="card-cvv-display" id="card-cvv-preview">•••</div>
										</div>
									</div>
								</div>
							</div>

							<!-- Card Fields -->
							<div class="payment-form-group" id="card-name-group">
								<label for="card-holder">Cardholder Name</label>
								<input type="text" id="card-holder" class="payment-input" placeholder="e.g. John Doe" oninput="updateCardPreview()">
								<div class="error-msg">Please enter the cardholder's name.</div>
							</div>

							<div class="payment-form-group" id="card-num-group">
								<label for="card-number">Card Number</label>
								<input type="text" id="card-number" class="payment-input" placeholder="0000 0000 0000 0000" maxlength="19" oninput="formatCardNumber(); updateCardPreview();">
								<div class="error-msg">Please enter a valid 16-digit card number.</div>
							</div>

							<div class="payment-form-row">
								<div class="payment-form-group" id="card-expiry-group">
									<label for="card-expiry">Expiration Date</label>
									<input type="text" id="card-expiry" class="payment-input" placeholder="MM/YY" maxlength="5" oninput="formatExpiry(); updateCardPreview();">
									<div class="error-msg">Enter a valid expiry date (MM/YY).</div>
								</div>
								<div class="payment-form-group" id="card-cvv-group">
									<label for="card-cvv">CVV</label>
									<input type="password" id="card-cvv" class="payment-input" placeholder="•••" maxlength="3" onfocus="flipCard(true)" onblur="flipCard(false)" oninput="updateCardPreview(); formatCVV();">
									<div class="error-msg">Enter a 3-digit CVV.</div>
								</div>
							</div>
						</div>

						<!-- 2. UPI Payment Panel -->
						<div id="upi-payment" class="payment-panel">
							<div class="upi-apps-grid">
								<div class="upi-app-card" onclick="selectUpiApp(this, 'Google Pay')">
									<img src="https://img.icons8.com/color/48/google-pay.png" alt="Google Pay">
									<span>Google Pay</span>
								</div>
								<div class="upi-app-card" onclick="selectUpiApp(this, 'PhonePe')">
									<img src="https://img.icons8.com/color/48/phonepe.png" alt="PhonePe">
									<span>PhonePe</span>
								</div>
								<div class="upi-app-card" onclick="selectUpiApp(this, 'Paytm')">
									<img src="https://img.icons8.com/color/48/paytm.png" alt="Paytm">
									<span>Paytm</span>
								</div>
								<div class="upi-app-card" onclick="selectUpiApp(this, 'BHIM UPI')">
									<i class="fa fa-mobile" style="font-size: 32px; color: #2563eb; width: auto; height: auto;"></i>
									<span style="display: block;">UPI ID</span>
								</div>
							</div>

							<div id="upi-id-container" class="payment-form-group">
								<label for="upi-id">Enter UPI ID</label>
								<input type="text" id="upi-id" class="payment-input" placeholder="username@bank">
								<div class="error-msg">Please enter a valid UPI ID (e.g. name@bank).</div>
							</div>

							<div class="qr-code-box">
								<img src="images/QR.jpg" alt="Payment QR Code">
								<p>Or scan this QR code with any UPI app to pay</p>
								<strong style="color: #2563eb; margin-top: 5px; display: inline-block;">Rs <%=amount%></strong>
							</div>
						</div>

						<!-- 3. Net Banking Panel -->
						<div id="net-banking" class="payment-panel">
							<div class="banks-grid">
								<div class="bank-card" onclick="selectBank(this, 'SBI')">
									<i class="fa fa-university"></i> SBI
								</div>
								<div class="bank-card" onclick="selectBank(this, 'HDFC')">
									<i class="fa fa-university"></i> HDFC
								</div>
								<div class="bank-card" onclick="selectBank(this, 'ICICI')">
									<i class="fa fa-university"></i> ICICI
								</div>
								<div class="bank-card" onclick="selectBank(this, 'Axis')">
									<i class="fa fa-university"></i> AXIS
								</div>
								<div class="bank-card" onclick="selectBank(this, 'Kotak')">
									<i class="fa fa-university"></i> KOTAK
								</div>
							</div>

							<div class="payment-form-group" id="bank-select-group">
								<label for="other-banks">Or Select Other Bank</label>
								<select id="other-banks" class="payment-input" style="height: auto;" onchange="document.querySelectorAll('.bank-card').forEach(c=>c.classList.remove('active'))">
									<option value="">-- Select Bank --</option>
									<option value="PNB">Punjab National Bank</option>
									<option value="BOB">Bank of Baroda</option>
									<option value="Canara">Canara Bank</option>
									<option value="IDBI">IDBI Bank</option>
									<option value="YES">Yes Bank</option>
								</select>
								<div class="error-msg">Please choose a bank to proceed.</div>
							</div>
						</div>

						<!-- 4. Mobile Wallets Panel -->
						<div id="mobile-wallets" class="payment-panel">
							<div class="upi-apps-grid">
								<div class="upi-app-card" onclick="selectWallet(this, 'Paytm Wallet')">
									<img src="https://img.icons8.com/color/48/paytm.png" alt="Paytm">
									<span>Paytm Wallet</span>
								</div>
								<div class="upi-app-card" onclick="selectWallet(this, 'Amazon Pay')">
									<i class="fa fa-amazon" style="font-size: 32px; color: #ff9900; width: auto; height: auto;"></i>
									<span style="display: block;">Amazon Pay</span>
								</div>
								<div class="upi-app-card" onclick="selectWallet(this, 'PayPal')">
									<i class="fa fa-paypal" style="font-size: 32px; color: #003087; width: auto; height: auto;"></i>
									<span style="display: block;">PayPal</span>
								</div>
							</div>
							<div class="payment-form-group" id="wallet-group">
								<div class="error-msg" style="text-align: center; font-size: 14px;">Please select a mobile wallet.</div>
							</div>
						</div>

						<!-- 5. COD Panel -->
						<div id="cod-payment" class="payment-panel">
							<div class="cod-box">
								<i class="fa fa-check-circle"></i>
								<div class="cod-info">
									<h5>Cash on Delivery Eligible</h5>
									<p>You can pay via Cash or UPI when the delivery agent arrives. There are no additional shipping charges for COD orders.</p>
								</div>
							</div>
						</div>

						<!-- Universal Checkout Submit Button -->
						<button type="button" class="payment-action-btn" onclick="submitCheckoutForm()">
							Confirm & Pay Rs <%=amount%>
						</button>
					</form>
				</div>
			</div>
		</div>
	</div>

	<!-- Secure Simulated Payment Loader Overlay -->
	<div class="payment-overlay" id="loader-overlay">
		<div class="payment-loader-card">
			<div class="spinner-ring"></div>
			<h4 style="font-weight: 700; color: #0f172a; margin-bottom: 5px;">Secure Payment Processing</h4>
			<p style="color: #64748b; font-size: 14px;">Please do not refresh the page or click back.</p>
			
			<div class="payment-status-steps">
				<div class="payment-step" id="step-connect">
					<i class="fa fa-circle-o-notch fa-spin"></i> Establishing secure gateway...
				</div>
				<div class="payment-step" id="step-verify">
					<i class="fa fa-circle-o"></i> Verifying transaction credentials...
				</div>
				<div class="payment-step" id="step-auth">
					<i class="fa fa-circle-o"></i> Waiting for bank authorization...
				</div>
				<div class="payment-step" id="step-success">
					<i class="fa fa-circle-o"></i> Payment Approved! Placing order...
				</div>
			</div>
		</div>
	</div>

	<jsp:include page="footer.html" />

	<!-- Core JavaScript Logic -->
	<script>
		let activeMethod = 'card-payment';
		let selectedUpiApp = '';
		let selectedBank = '';
		let selectedWallet = '';

		function switchTab(event, methodId) {
			// Tab active states
			document.querySelectorAll('.payment-tab-btn').forEach(btn => btn.classList.remove('active'));
			event.currentTarget.classList.add('active');

			// Panel active states
			document.querySelectorAll('.payment-panel').forEach(panel => panel.classList.remove('active'));
			document.getElementById(methodId).classList.add('active');

			activeMethod = methodId;
			clearErrors();
		}

		// Interactive Card Flip
		function flipCard(shouldFlip) {
			const card = document.getElementById('virtual-card');
			if (shouldFlip) {
				card.classList.add('flipped');
			} else {
				card.classList.remove('flipped');
			}
		}

		// Live Card Visual Preview Sync
		function updateCardPreview() {
			const holder = document.getElementById('card-holder').value.trim();
			const number = document.getElementById('card-number').value.trim();
			const expiry = document.getElementById('card-expiry').value.trim();
			const cvv = document.getElementById('card-cvv').value.trim();

			// Sync Holder
			document.getElementById('card-holder-preview').innerText = holder ? holder.toUpperCase() : 'YOUR NAME';

			// Sync Number & Detect Brand
			const cleanNum = number.replace(/\s+/g, '');
			document.getElementById('card-num-preview').innerText = number ? number : '•••• •••• •••• ••••';
			
			const brandLogo = document.getElementById('card-brand-logo');
			if (cleanNum.startsWith('4')) {
				brandLogo.innerText = 'VISA';
				brandLogo.style.color = '#3b82f6';
			} else if (cleanNum.startsWith('5')) {
				brandLogo.innerText = 'MASTERCARD';
				brandLogo.style.color = '#ef4444';
			} else if (cleanNum.startsWith('6')) {
				brandLogo.innerText = 'RUPAY';
				brandLogo.style.color = '#0284c7';
			} else {
				brandLogo.innerText = 'CARD';
				brandLogo.style.color = '#ffffff';
			}

			// Sync Expiry
			document.getElementById('card-expiry-preview').innerText = expiry ? expiry : 'MM/YY';

			// Sync CVV
			document.getElementById('card-cvv-preview').innerText = cvv ? cvv.replace(/./g, '•') : '•••';
		}

		// Input Formats & Restrict Inputs
		function formatCardNumber() {
			const input = document.getElementById('card-number');
			let value = input.value.replace(/\D/g, '');
			let formatted = '';
			for (let i = 0; i < value.length; i++) {
				if (i > 0 && i % 4 === 0) formatted += ' ';
				formatted += value[i];
			}
			input.value = formatted;
		}

		function formatExpiry() {
			const input = document.getElementById('card-expiry');
			let value = input.value.replace(/\D/g, '');
			if (value.length > 2) {
				input.value = value.substring(0, 2) + '/' + value.substring(2, 4);
			} else {
				input.value = value;
			}
		}

		function formatCVV() {
			const input = document.getElementById('card-cvv');
			input.value = input.value.replace(/\D/g, '');
		}

		// Selector Helpers
		function selectUpiApp(card, appName) {
			document.querySelectorAll('#upi-payment .upi-app-card').forEach(c => c.classList.remove('active'));
			card.classList.add('active');
			selectedUpiApp = appName;
			
			const upiIdGroup = document.getElementById('upi-id-container');
			if (appName === 'BHIM UPI') {
				upiIdGroup.style.display = 'block';
			} else {
				upiIdGroup.style.display = 'none';
				document.getElementById('upi-id').value = '';
			}
			clearErrors();
		}

		function selectBank(card, bankName) {
			document.querySelectorAll('.bank-card').forEach(c => c.classList.remove('active'));
			document.getElementById('other-banks').value = '';
			card.classList.add('active');
			selectedBank = bankName;
			clearErrors();
		}

		function selectWallet(card, walletName) {
			document.querySelectorAll('#mobile-wallets .upi-app-card').forEach(c => c.classList.remove('active'));
			card.classList.add('active');
			selectedWallet = walletName;
			clearErrors();
		}

		// Error cleaning helper
		function clearErrors() {
			document.querySelectorAll('.payment-form-group').forEach(grp => grp.classList.remove('has-error'));
			document.getElementById('wallet-group').classList.remove('has-error');
		}

		// Checkout form validation
		function validateForm() {
			clearErrors();
			let isValid = true;

			if (activeMethod === 'card-payment') {
				const holder = document.getElementById('card-holder').value.trim();
				const number = document.getElementById('card-number').value.replace(/\s+/g, '');
				const expiry = document.getElementById('card-expiry').value.trim();
				const cvv = document.getElementById('card-cvv').value.trim();

				if (!holder) {
					document.getElementById('card-name-group').classList.add('has-error');
					isValid = false;
				}
				if (number.length !== 16) {
					document.getElementById('card-num-group').classList.add('has-error');
					isValid = false;
				}
				
				// Expiry Validation
				const expiryParts = expiry.split('/');
				if (expiryParts.length !== 2 || expiryParts[0].length !== 2 || expiryParts[1].length !== 2) {
					document.getElementById('card-expiry-group').classList.add('has-error');
					isValid = false;
				} else {
					const month = parseInt(expiryParts[0]);
					const year = parseInt('20' + expiryParts[1]);
					const now = new Date();
					const curMonth = now.getMonth() + 1;
					const curYear = now.getFullYear();
					
					if (month < 1 || month > 12 || year < curYear || (year === curYear && month < curMonth)) {
						document.getElementById('card-expiry-group').classList.add('has-error');
						isValid = false;
					}
				}

				if (cvv.length !== 3) {
					document.getElementById('card-cvv-group').classList.add('has-error');
					isValid = false;
				}
			} 
			else if (activeMethod === 'upi-payment') {
				if (!selectedUpiApp) {
					alert('Please choose a UPI app or UPI ID option.');
					isValid = false;
				} else if (selectedUpiApp === 'BHIM UPI') {
					const upiId = document.getElementById('upi-id').value.trim();
					const upiRegex = /^[a-zA-Z0-9.\-_]{2,256}@[a-zA-Z]{2,64}$/;
					if (!upiRegex.test(upiId)) {
						document.getElementById('upi-id-container').classList.add('has-error');
						isValid = false;
					}
				}
			} 
			else if (activeMethod === 'net-banking') {
				const dropdownBank = document.getElementById('other-banks').value;
				const activeBankCard = document.querySelector('.bank-card.active');
				
				if (!activeBankCard && !dropdownBank) {
					document.getElementById('bank-select-group').classList.add('has-error');
					isValid = false;
				}
			} 
			else if (activeMethod === 'mobile-wallets') {
				if (!selectedWallet) {
					document.getElementById('wallet-group').classList.add('has-error');
					isValid = false;
				}
			}

			return isValid;
		}

		// Simulated Secure Payment flow and Form Submission
		function submitCheckoutForm() {
			if (!validateForm()) {
				// Scroll to first error
				const firstErr = document.querySelector('.has-error');
				if (firstErr) {
					firstErr.scrollIntoView({ behavior: 'smooth', block: 'center' });
				}
				return;
			}

			// Display simulated overlay loader
			const overlay = document.getElementById('loader-overlay');
			overlay.style.display = 'flex';

			const stepConnect = document.getElementById('step-connect');
			const stepVerify = document.getElementById('step-verify');
			const stepAuth = document.getElementById('step-auth');
			const stepSuccess = document.getElementById('step-success');

			// Simulated transition steps
			setTimeout(() => {
				stepConnect.classList.add('completed');
				stepConnect.querySelector('i').className = 'fa fa-check-circle';
				
				stepVerify.classList.add('active');
				stepVerify.querySelector('i').className = 'fa fa-circle-o-notch fa-spin';
			}, 800);

			setTimeout(() => {
				stepVerify.classList.add('completed');
				stepVerify.querySelector('i').className = 'fa fa-check-circle';
				
				stepAuth.classList.add('active');
				stepAuth.querySelector('i').className = 'fa fa-circle-o-notch fa-spin';
			}, 1600);

			setTimeout(() => {
				stepAuth.classList.add('completed');
				stepAuth.querySelector('i').className = 'fa fa-check-circle';
				
				stepSuccess.classList.add('active');
				stepSuccess.querySelector('i').className = 'fa fa-circle-o-notch fa-spin';
			}, 2400);

			setTimeout(() => {
				stepSuccess.classList.add('completed');
				stepSuccess.querySelector('i').className = 'fa fa-check-circle';
				
				// Final Submit to Servlet
				document.getElementById('secure-payment-form').submit();
			}, 3200);
		}
	</script>
</body>
</html>