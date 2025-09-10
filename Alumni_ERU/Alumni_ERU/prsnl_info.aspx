<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="prsnl_info.aspx.cs" Inherits="Alumni_ERU.prsnl_info" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>University Personal Identification Form</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link rel="icon" type="image/x-icon" href="resources/logo_bare.ico" />
    <link rel="stylesheet" href="style.css" />


</head>
<body class="bg-gray-100 bg-main flex flex-col pt-24 px-4 min-h-screen">
    <!-- Navigation Bar -->
    <nav class="bg-nav shadow-xl fixed top-0 left-0 right-0 z-50">
        <div class="max-w-7xl mx-auto px-6 w-full">
            <div class="flex justify-between items-center w-full">
                <!-- Logo -->
                <div class="flex-shrink-0">
                    <a href="https://lms.eru.edu.eg" class="flex items-center py-1 px-2 group">
                        <img src="resources/logo_bare.png" alt="ERU Logo" class="h-20 w-20  transform transition-transform duration-300 group-hover:rotate-12">
                        <span class="font-bold text-white text-xl tracking-tight">Egyptian Russian University</span>
                    </a>
                </div>

                <!-- Mobile menu button -->
                <div class="md:hidden">
                    <button class="outline-none mobile-menu-button">
                        <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path>
                        </svg>
                    </button>
                </div>
                <!-- Desktop Navbar -->
                <div class="hidden md:flex space-x-4">
                    <a href="dsh_brd.html" class="py-4 px-2 text-white hover:text-blue-200 transition duration-300 flex items-center">
                        <i class="fas fa-tachometer-alt text-xl mr-1"></i>
                        <span class="font-medium">Home</span>
                    </a>
                    <a href="#" class="py-4 px-2 text-white hover:text-blue-200 transition duration-300 flex items-center relative">
                        <i class="fas fa-bell text-xl mr-1"></i>
                        <span class="font-medium">Notifications</span>
                        <span class="absolute top-2 right-0 bg-red-500 text-white text-xs rounded-full h-5 w-5 flex items-center justify-center">3</span>
                    </a>
                    <a href="index.aspx" class="py-4 px-2 text-white hover:text-red-300 transition duration-300 flex items-center">
                        <i class="fas fa-sign-out-alt text-xl mr-1"></i>
                        <span class="font-medium">Logout</span>
                    </a>
                </div>
            </div>
        </div>
        <!-- Mobile Menu -->
        <div class="hidden mobile-menu mt-20">
            <ul class="">
                <li>
                    <a
                        href="dsh_brd.html"
                        class="block text-sm px-2 py-4 text-white hover:bg-blue-600 hover:text-white transition duration-300 flex items-center">
                        <i class="fas fa-user-circle mr-2"></i>Home
                    </a>
                </li>
                <li>
                    <a
                        href="#"
                        class="block text-sm px-2 py-4 text-white hover:bg-blue-600 hover:text-white transition duration-300 flex items-center">
                        <i class="fas fa-bell mr-2"></i>Notifications
                <span
                    class="ml-auto bg-red-500 text-white text-xs rounded-full h-5 w-5 flex items-center justify-center">3</span>
                    </a>
                </li>
                <li>
                    <a
                        href="index.aspx"
                        class="block text-sm px-2 py-4 text-white hover:bg-red-600 hover:text-white transition duration-300 flex items-center">
                        <i class="fas fa-sign-out-alt mr-2"></i>Logout
                    </a>
                </li>
            </ul>
        </div>
    </nav>

    <div class="flex items-center justify-center">
        <div class="w-full max-w-2xl mx-4 mt-8">
            <div class="bg-white rounded-2xl shadow-2xl overflow-hidden sm:mx-0">
                <!-- Header -->
                <div class="bg-banner py-6 sm:py-8 px-6 sm:px-10 text-white shadow-md rounded-t-xl">
                    <div class="flex items-center justify-between">
                        <div>
                            <h1 class="text-2xl font-bold">Egyptian Russian University</h1>
                            <p class="text-blue-100">Personal Identification Form</p>
                        </div>
                        <div class="bg-white p-3 rounded-full">
                            <i class="fas fa-user-graduate text-blue-600 text-2xl"></i>
                        </div>
                    </div>
                </div>

                <!-- Progress Bar -->
                <div class="bg-gray-100 h-3 w-full rounded-full overflow-hidden">
                    <div class="h-full transition-all duration-500 shadow-lg" id="progressBar" style="width: 0%; background: linear-gradient(to right, #60a5fa, #6366f1);"></div>
                </div>

                <form id="personalForm" runat="server" class="p-4 sm:p-6 md:p-8 space-y-4 sm:space-y-6">

                    <asp:ValidationSummary
                        ID="validationSummary"
                        runat="server"
                        ValidationGroup="PersonalInfo"
                        DisplayMode="BulletList"
                        class="text-red-600 bg-red-50 border border-red-200 rounded-lg p-4 mb-6 hidden"
                        HeaderText="Please correct the following errors:" />

                    <div>
                        <h2 class="text-xl sm:text-2xl font-bold text-gray-800 mb-6 sm:mb-8">Personal Information
                        </h2>

                        <!-- National ID -->
                        <div class="mb-4 sm:mb-6">
                            <label for="nationalId" class="block text-sm font-medium text-gray-700 mb-1 flex items-center">
                                <span class="bg-blue-100 text-blue-800 p-1 rounded mr-2">
                                    <i class="fas fa-id-card text-xs"></i>
                                </span>
                                National ID
                            </label>
                            <div class="relative">


                                <asp:TextBox
                                    ID="nationalId"
                                    runat="server"
                                    class="w-full px-4 py-3 sm:px-5 sm:py-4 rounded-xl border border-gray-200 input-highlight focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm sm:text-base shadow-sm transition-all duration-200 hover:shadow-md"
                                    placeholder="Enter your national ID number"
                                    pattern="[0-9]{10,20}"
                                    title="Please enter a valid national ID number (digits only)">
                                </asp:TextBox>

                                <asp:RequiredFieldValidator
                                    ID="nationalIdValidator"
                                    runat="server"
                                    ControlToValidate="nationalId"
                                    ErrorMessage="National ID is required"
                                    Display="None"
                                    ValidationGroup="PersonalInfo">
                                </asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator
                                    ID="nationalIdRegexValidator"
                                    runat="server"
                                    ControlToValidate="nationalId"
                                    ValidationExpression="[0-9]{10,20}"
                                    ErrorMessage="Please enter a valid national ID number (digits only)"
                                    Display="None"
                                    ValidationGroup="PersonalInfo">
                                </asp:RegularExpressionValidator>



                                <div class="absolute inset-y-0 right-0 flex items-center pr-3 pointer-events-none text-gray-400 hidden" id="nationalIdValid">
                                    <i class="fas fa-check-circle text-green-500"></i>
                                </div>
                            </div>
                            <p class="mt-1 text-xs text-gray-500">Enter your government-issued national ID number</p>
                        </div>

                        <!-- Personal Email -->
                        <div class="mb-6">
                            <label for="personalEmail" class="block text-sm font-medium text-gray-700 mb-1 flex items-center">
                                <span class="bg-blue-100 text-blue-800 p-1 rounded mr-2">
                                    <i class="fas fa-envelope text-xs"></i>
                                </span>
                                Personal Email
                            </label>
                            <div class="relative">

                                <asp:TextBox
                                    ID="personalEmail"
                                    runat="server"
                                    TextMode="Email"
                                    class="w-full px-4 py-3 rounded-lg border border-gray-300 input-highlight focus:outline-none focus:ring-2 focus:ring-blue-500"
                                    placeholder="yourname@example.com">
                                </asp:TextBox>
                                <asp:RequiredFieldValidator
                                    ID="personalEmailValidator"
                                    runat="server"
                                    ControlToValidate="personalEmail"
                                    ErrorMessage="Personal Email is required"
                                    Display="None"
                                    ValidationGroup="PersonalInfo">
                                </asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator
                                    ID="personalEmailRegexValidator"
                                    runat="server"
                                    ControlToValidate="personalEmail"
                                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                                    ErrorMessage="Please enter a valid email address"
                                    Display="None"
                                    ValidationGroup="PersonalInfo">
                                </asp:RegularExpressionValidator>


                                <div class="absolute inset-y-0 right-0 flex items-center pr-3 pointer-events-none text-gray-400 hidden" id="emailValid">
                                    <i class="fas fa-check-circle text-green-500"></i>
                                </div>
                            </div>
                            <p class="mt-1 text-xs text-gray-500">We'll send important communications to this email</p>
                        </div>

                        <!-- Address -->
                        <div class="mb-6">
                            <label for="address" class="block text-sm font-medium text-gray-700 mb-1 flex items-center">
                                <span class="bg-blue-100 text-blue-800 p-1 rounded mr-2">
                                    <i class="fas fa-home text-xs"></i>
                                </span>
                                Address
                            </label>

                            <asp:TextBox
                                ID="address"
                                runat="server"
                                TextMode="MultiLine"
                                Rows="3"
                                class="w-full px-4 py-3 rounded-lg border border-gray-300 input-highlight focus:outline-none focus:ring-2 focus:ring-blue-500"
                                placeholder="Enter your full address">
                            </asp:TextBox>
                            <asp:RequiredFieldValidator
                                ID="addressValidator"
                                runat="server"
                                ControlToValidate="address"
                                ErrorMessage="Address is required"
                                Display="None"
                                ValidationGroup="PersonalInfo">
                            </asp:RequiredFieldValidator>


                            <p class="mt-1 text-xs text-gray-500">Include street, city, and postal code</p>
                        </div>

                        <!-- Phone Number -->
                        <div class="mb-6">
                            <label for="phoneNumber" class="block text-sm font-medium text-gray-700 mb-1 flex items-center">
                                <span class="bg-blue-100 text-blue-800 p-1 rounded mr-2">
                                    <i class="fas fa-phone text-xs"></i>
                                </span>
                                Phone Number
                            </label>
                            <div class="relative">

                                <asp:TextBox
                                    ID="phoneNumber"
                                    runat="server"
                                    TextMode="Phone"
                                    class="w-full px-4 py-3 rounded-lg border border-gray-300 input-highlight focus:outline-none focus:ring-2 focus:ring-blue-500"
                                    placeholder="+2 (010) 150-34190"
                                    title="Please enter a valid phone number">
                                </asp:TextBox>
                                <asp:RequiredFieldValidator
                                    ID="phoneNumberValidator"
                                    runat="server"
                                    ControlToValidate="phoneNumber"
                                    ErrorMessage="Phone Number is required"
                                    Display="None"
                                    ValidationGroup="PersonalInfo">
                                </asp:RequiredFieldValidator>

                                <div class="absolute inset-y-0 right-0 flex items-center pr-3 pointer-events-none text-gray-400 hidden" id="phoneValid">
                                    <i class="fas fa-check-circle text-green-500"></i>
                                </div>
                            </div>
                            <p class="mt-1 text-xs text-gray-500">Include country code if international</p>
                        </div>

                        <!-- Birth Date -->
                        <div class="mb-6">
                            <label for="birthDate" class="block text-sm font-medium text-gray-700 mb-1 flex items-center">
                                <span class="bg-blue-100 text-blue-800 p-1 rounded mr-2">
                                    <i class="fas fa-birthday-cake text-xs"></i>
                                </span>
                                Birth Date
                            </label>
                            <div class="relative">
                                <input
                                    type="date"
                                    id="birthDate"
                                    name="birthDate"
                                    class="w-full px-4 py-3 rounded-lg border border-gray-300 input-highlight focus:outline-none focus:ring-2 focus:ring-blue-500"
                                    required
                                    max="2005-12-31" />
                                <div class="absolute inset-y-0 right-0 flex items-center pr-3 pointer-events-none text-gray-400 hidden" id="birthDateValid">
                                    <i class="fas fa-check-circle text-green-500"></i>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Form Actions -->
                    <div class="flex flex-col sm:flex-row justify-between gap-4 pt-4 border-t border-gray-200">

                        <asp:Button
                            ID="backButton"
                            runat="server"
                            Text="Back"
                            class="px-6 py-3 sm:px-8 sm:py-4 rounded-xl text-gray-700 font-bold hover:bg-gray-100 transition-all duration-300 w-full sm:w-auto border border-gray-200 hover:shadow-md flex items-center justify-center"
                            OnClientClick="history.back(); return false;" />

                        <asp:Button
                            ID="submit_prsnl_btn"
                            runat="server"
                            Text="Submit"
                            class="px-6 py-3 sm:px-8 sm:py-4 gradient-bg-btn text-white rounded-xl font-bold hover:from-blue-700 hover:to-indigo-700 transition-all duration-300 shadow-lg hover:shadow-xl flex items-center justify-center w-full sm:w-auto transform hover:scale-105"
                            ValidationGroup="PersonalInfo"
                            OnClick="submit_prsnl_btn_Click" />

                    </div>
                    <div>
                        <asp:Label ID="prsnl_ver" runat="server" Text="" Visible="False" Class="text-center text-red-800 font-small py-2 block w-full"></asp:Label>
                    </div>

                </form>
            </div>
        </div>
    </div>


    <footer class="py-6 mt-8">
        <div class="container mx-auto px-4 text-center text-gray-500 text-sm">
            <p>© 2023 Alumni Network. All rights reserved.</p>
            <div class="mt-2 flex justify-center space-x-4">
                <a href="#" class="hover:text-indigo-600"><i class="fab fa-facebook"></i></a>
                <a href="#" class="hover:text-indigo-600"><i class="fab fa-twitter"></i></a>
                <a href="#" class="hover:text-indigo-600"><i class="fab fa-linkedin"></i></a>
                <a href="#" class="hover:text-indigo-600"><i class="fab fa-instagram"></i></a>
            </div>
        </div>
    </footer>



    <script>
        // Form validation for ASP.NET
        function validateForm() {
            // Validate all fields
            let isValid = true;
            const fields = ['nationalId', 'personalEmail', 'address', 'phoneNumber', 'birthDate'];

            fields.forEach(field => {
                const input = document.getElementById(field);
                if (input && !input.checkValidity()) {
                    input.classList.add('shake', 'border-red-500');
                    setTimeout(() => {
                        input.classList.remove('shake');
                    }, 500);
                    isValid = false;
                } else if (input) {
                    input.classList.remove('border-red-500');
                }
            });

            return isValid;
        }

        // Real-time validation indicators
        document.addEventListener('DOMContentLoaded', function () {
            // Update progress bar function
            function updateProgress() {
                const requiredFields = ['nationalId', 'personalEmail', 'address', 'phoneNumber', 'birthDate'];
                let filledFields = 0;
                const totalFields = requiredFields.length;

                requiredFields.forEach(fieldId => {
                    const field = document.getElementById(fieldId);
                    if (field && field.value && field.value.trim() !== '') {
                        filledFields++;
                    }
                });

                const progress = totalFields > 0 ? (filledFields / totalFields) * 100 : 0;
                const progressBar = document.getElementById('progressBar');
                if (progressBar) {
                    progressBar.style.width = `${progress}%`;

                    // Change color based on progress
                    if (progress < 30) {
                        progressBar.style.background = 'linear-gradient(to right, #f87171, #ef4444)'; // Red gradient
                    } else if (progress < 70) {
                        progressBar.style.background = 'linear-gradient(to right, #60a5fa, #6366f1)'; // Blue gradient
                    } else {
                        progressBar.style.background = 'linear-gradient(to right, #34d399, #10b981)'; // Green gradient
                    }
                }
            }

            // National ID validation
            const nationalId = document.getElementById('nationalId');
            if (nationalId) {
                nationalId.addEventListener('input', function () {
                    const validIcon = document.getElementById('nationalIdValid');
                    if (validIcon) {
                        if (this.checkValidity()) {
                            validIcon.classList.remove('hidden');
                            this.classList.remove('border-red-500');
                        } else {
                            validIcon.classList.add('hidden');
                        }
                    }
                    updateProgress();
                });
            }

            // Email validation
            const personalEmail = document.getElementById('personalEmail');
            if (personalEmail) {
                personalEmail.addEventListener('input', function () {
                    const validIcon = document.getElementById('emailValid');
                    if (validIcon) {
                        if (this.checkValidity()) {
                            validIcon.classList.remove('hidden');
                            this.classList.remove('border-red-500');
                        } else {
                            validIcon.classList.add('hidden');
                        }
                    }
                    updateProgress();
                });
            }

            // Address validation
            const address = document.getElementById('address');
            if (address) {
                address.addEventListener('input', function () {
                    updateProgress();
                });
            }

            // Phone validation
            const phoneNumber = document.getElementById('phoneNumber');
            if (phoneNumber) {
                phoneNumber.addEventListener('input', function () {
                    const validIcon = document.getElementById('phoneValid');
                    if (validIcon) {
                        if (this.checkValidity()) {
                            validIcon.classList.remove('hidden');
                            this.classList.remove('border-red-500');
                        } else {
                            validIcon.classList.add('hidden');
                        }
                    }
                    updateProgress();
                });
            }

            // Birth date validation
            const birthDate = document.getElementById('birthDate');
            if (birthDate) {
                birthDate.addEventListener('change', function () {
                    const validIcon = document.getElementById('birthDateValid');
                    if (validIcon) {
                        if (this.checkValidity()) {
                            validIcon.classList.remove('hidden');
                            this.classList.remove('border-red-500');
                        } else {
                            validIcon.classList.add('hidden');
                        }
                    }
                    updateProgress();
                });
            }

            // Initialize progress
            updateProgress();

            // Mobile menu toggle
            const btn = document.querySelector('.mobile-menu-button');
            const menu = document.querySelector('.mobile-menu');

            if (btn && menu) {
                btn.addEventListener('click', () => {
                    menu.classList.toggle('hidden');
                });
            }
        });

    </script>
</body>
</html>
