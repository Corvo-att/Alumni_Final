<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="reg.aspx.cs" Inherits="Alumni_ERU.reg" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Alumni Registration | University Connect</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link
        rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link rel="icon" type="image/x-icon" href="resources/logo_bare.ico" />
    <link rel="stylesheet" href="style.css" />
    <style>
        input::-ms-reveal {
            display: none;
        }
    </style>
</head>
<body class="bg-gray-50 body2 flex items-center justify-center p-4">
    <div class="max-w-6xl w-full grid grid-cols-1 lg:grid-cols-2 gap-8">
        <!-- Left Column - Illustration and Info -->
        <div
            class="hidden lg:flex flex-col justify-center items-center p-8 rounded-2xl gradient-bg-reg text-white relative overflow-hidden">
            <div class="absolute top-0 left-0 w-full h-full opacity-10">
                <div
                    class="absolute top-20 left-20 w-32 h-32 rounded-full bg-white animate-float">
                </div>
                <div
                    class="absolute bottom-20 right-20 w-40 h-40 rounded-full bg-white animate-float"
                    style="animation-delay: 2s">
                </div>
                <div
                    class="absolute top-1/3 right-1/4 w-24 h-24 rounded-full bg-white animate-float"
                    style="animation-delay: 4s">
                </div>
            </div>

            <div class="relative z-10 text-center">
                <h1 class="text-4xl font-bold mb-4">Welcome Back!</h1>
                <p class="text-xl mb-8">
                    Join our growing network of successful alumni and stay connected with your alma mater.
                </p>

                <div class="flex flex-col space-y-4 mb-8">
                    <div class="flex items-center">
                        <div
                            class="w-10 h-10 rounded-full flex items-center justify-center mr-4">
                            <i class="fas fa-network-wired text-white"></i>
                        </div>
                        <p>Network with fellow graduates</p>
                    </div>
                    <div class="flex items-center">
                        <div
                            class="w-10 h-10 rounded-full flex items-center justify-center mr-4">
                            <i class="fas fa-briefcase text-white"></i>
                        </div>
                        <p>Access exclusive career opportunities</p>
                    </div>
                    <div class="flex items-center">
                        <div
                            class="w-10 h-10 rounded-full flex items-center justify-center mr-4">
                            <i class="fas fa-calendar-alt text-white"></i>
                        </div>
                        <p>Stay updated on university events</p>
                    </div>
                </div>

                <div class="border-t border-blue-300 pt-6">
                    <p class="text-blue-200">Already have an account?</p>
                    <a
                        href="index.aspx"
                        class="inline-block mt-2 px-6 py-2 bg-white text-blue-600 rounded-full font-medium hover:bg-blue-50 transition">Sign In</a>
                </div>
            </div>
        </div>

        <!-- Right Column - Registration Form -->
        <div class="bg-white rounded-2xl shadow-xl p-8 md:p-10">
            <div class="flex justify-between items-center mb-8">
                <div>
                    <h2 class="text-3xl font-bold text-gray-800">Alumni Registration
                    </h2>
                    <p class="text-gray-600">Please fill in your details</p>
                </div>
                <div>
                    <img
                        src="resources/logo_bare.png"
                        alt="Logo"
                        class="w-20 h-20 flex justify-center" />
                </div>
            </div>


            <form id="registrationForm" runat="server" class="space-y-6">
                <div>
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                        <div>
                            <label
                                for="firstName"
                                class="block text-sm font-medium text-gray-700 mb-1">
                                First Name *</label>
                            <div class="relative">
                                <div
                                    class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                    <i class="fas fa-user text-gray-400"></i>
                                </div>

                                <asp:TextBox ID="firstName" runat="server"
                                    required
                                    class="pl-10 w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-blue-500 input-focus transition"
                                    placeholder="Corvo"></asp:TextBox>

                            </div>
                        </div>
                        <div>
                            <label
                                for="lastName"
                                class="block text-sm font-medium text-gray-700 mb-1">
                                Last Name *</label>
                            <div class="relative">
                                <div
                                    class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                    <i class="fas fa-user text-gray-400"></i>
                                </div>

                                <asp:TextBox ID="lastName" runat="server"
                                    required
                                    class="pl-10 w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-blue-500 input-focus transition"
                                    placeholder="Attano"></asp:TextBox>

                            </div>
                        </div>
                    </div>
                </div>

                <div>
                    <label
                        for="email"
                        class="block text-sm font-medium text-gray-700 mb-1">
                        Academic Email *</label>
                    <div class="relative">
                        <div
                            class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                            <i class="fas fa-envelope text-gray-400"></i>
                        </div>

                        <asp:TextBox ID="email" runat="server"
                            class="pl-10 w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-blue-500 input-focus transition"
                            placeholder="234002@eru.edu.eg"></asp:TextBox>

                    </div>
                    <asp:RequiredFieldValidator
                        ID="rfvEmail"
                        runat="server"
                        ControlToValidate="email"
                        ErrorMessage="Email is required."
                        ForeColor="Red"
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>

                    <asp:RegularExpressionValidator
                        ID="revEmail"
                        runat="server"
                        ControlToValidate="email"
                        ValidationExpression="^2\d{5}@eru\.edu\.eg$"
                        ErrorMessage="Must an offical acadamic Email (e.g:234002@eru.edu.eg)."
                        ForeColor="Red"
                        Display="Dynamic">
                    </asp:RegularExpressionValidator>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <label
                            for="graduationYear"
                            class="block text-sm font-medium text-gray-700 mb-1">
                            Graduation Year *</label>
                        <div class="relative">
                            <div
                                class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                <i class="fas fa-calendar text-gray-400"></i>
                            </div>


                            <asp:DropDownList ID="graduationYear" runat="server"
                                required
                                class="pl-10 w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-blue-500 input-focus appearance-none bg-white">
                                <asp:ListItem Value="" Text="Select Year" Selected="True"></asp:ListItem>
                            </asp:DropDownList>

                            <div
                                class="absolute inset-y-0 right-0 flex items-center pr-3 pointer-events-none">
                                <i class="fas fa-chevron-down text-gray-400"></i>
                            </div>
                        </div>
                    </div>
                    <div>
                        <label
                            for="degree"
                            class="block text-sm font-medium text-gray-700 mb-1">
                            Degree *</label>
                        <div class="relative">
                            <div
                                class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                <i class="fas fa-graduation-cap text-gray-400"></i>
                            </div>

                            <asp:DropDownList ID="degree" runat="server"
                                required
                                class="pl-10 w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-blue-500 input-focus appearance-none bg-white">
                                <asp:ListItem Value="" Text="Select Degree"></asp:ListItem>
                                <asp:ListItem Value="bachelor" Text="Bachelor's Degree"></asp:ListItem>
                                <asp:ListItem Value="master" Text="Master's Degree"></asp:ListItem>
                                <asp:ListItem Value="phd" Text="PhD"></asp:ListItem>
                                <asp:ListItem Value="other" Text="Other"></asp:ListItem>
                            </asp:DropDownList>


                            <div
                                class="absolute inset-y-0 right-0 flex items-center pr-3 pointer-events-none">
                                <i class="fas fa-chevron-down text-gray-400"></i>
                            </div>
                        </div>
                    </div>
                </div>

                <div>
                    <label
                        for="major"
                        class="block text-sm font-medium text-gray-700 mb-1">
                        Major/Field of Study *</label>
                    <div class="relative">
                        <div
                            class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                            <i class="fas fa-book text-gray-400"></i>
                        </div>

                        <asp:TextBox ID="major" runat="server"
                            required
                            class="pl-10 w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-blue-500 input-focus transition"
                            placeholder="Computer Science"></asp:TextBox>

                    </div>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <label
                            for="password"
                            class="block text-sm font-medium text-gray-700 mb-1">
                            Password *</label>
                        <div class="relative">
                            <div
                                class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                <i class="fas fa-lock text-gray-400"></i>
                            </div>

                            <asp:TextBox ID="password_reg" runat="server"
                                required
                                TextMode="Password"
                                class="pl-10 w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-blue-500 input-focus transition"
                                placeholder="••••••••"></asp:TextBox>

                            <div class="absolute inset-y-0 right-0 pr-3 flex items-center">
                                <button
                                    type="button"
                                    class="text-gray-400 hover:text-gray-600 focus:outline-none"
                                    onclick="togglePassword('<%= password_reg.ClientID %>')">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>
                        </div>
                        <p class="mt-1 text-xs text-gray-500">Minimum 8 characters</p>
                    </div>
                    <div>
                        <label
                            for="confirmPassword"
                            class="block text-sm font-medium text-gray-700 mb-1">
                            Confirm Password *</label>
                        <div class="relative">
                            <div
                                class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                <i class="fas fa-lock text-gray-400"></i>
                            </div>

                            <asp:TextBox ID="confirmPassword" runat="server"
                                required
                                TextMode="Password"
                                class="pl-10 w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-blue-500 input-focus transition"
                                placeholder="••••••••"></asp:TextBox>

                            <div class="absolute inset-y-0 right-0 pr-3 flex items-center">
                                <button
                                    type="button"
                                    class="text-gray-400 hover:text-gray-600 focus:outline-none"
                                    onclick="togglePassword('<%= confirmPassword.ClientID %>')">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
                <asp:Label ID="lblPasswordError" runat="server" ForeColor="Red" class="text-sm"></asp:Label>

                <div class="flex items-start">
                    <div class="flex items-center h-5">

                        <asp:CheckBox ID="chkTerms" runat="server"
                            Class="focus:ring-blue-500 h-4 w-4 text-blue-600 border-gray-300 rounded checkbox" />
                    </div>



                    <div class="ml-3 text-sm mt-1">
                        <label for="terms" class="font-medium text-gray-700">
                            I agree to the
                       <a href="#" class="text-blue-600 hover:text-blue-500">Terms of Service</a>
                            and
                       <a href="#" class="text-blue-600 hover:text-blue-500">Privacy Policy</a></label>
                    </div>
                </div>


                <asp:CustomValidator ID="cvTerms" runat="server"
                    ErrorMessage="You must agree to the terms and conditions."
                    ForeColor="Red"
                    Display="Dynamic"
                    ValidateEmptyText="true"
                    OnServerValidate="cvTerms_ServerValidate">
                </asp:CustomValidator>

                <div>

                    <asp:Button ID="reg_btn" runat="server"
                        Text="Register Now"
                        class="w-full btn-primary text-white py-3 px-4 rounded-lg font-medium hover:opacity-90 transition focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2"
                        OnClientClick="return validatePasswords();"
                        OnClick="reg_btn_Click" />

                </div>
                <asp:Label ID="user_ver" runat="server" Text="" Visible="False" Class="text-center text-red-800 font-small py-2 block w-full"></asp:Label>
                <div class="text-center text-sm text-gray-600">
                    <p>
                        Already have an account?
              <a
                  href="index.aspx"
                  class="text-blue-600 font-medium hover:text-blue-500">Sign in here</a>
                    </p>
                </div>


            </form>
        </div>
    </div>


    <script>
        // Toggle password visibility 
        function togglePassword(fieldClientId) {
            const field = document.getElementById(fieldClientId);
            if (field) {
                const icon = field.nextElementSibling.querySelector("i");
                if (field.type === "password") {
                    field.type = "text";
                    if (icon) {
                        icon.classList.remove("fa-eye");
                        icon.classList.add("fa-eye-slash");
                    }
                } else {
                    field.type = "password";
                    if (icon) {
                        icon.classList.remove("fa-eye-slash");
                        icon.classList.add("fa-eye");
                    }
                }
            }
        }

        // Password validation (client-side only)
        function validatePasswords() {
            const passwordField = document.getElementById('<%= password_reg.ClientID %>');
            const confirmPasswordField = document.getElementById('<%= confirmPassword.ClientID %>');

            if (passwordField && confirmPasswordField) {
                const password = passwordField.value;
                const confirmPassword = confirmPasswordField.value;

                if (password !== confirmPassword) {
                    alert("Passwords do not match!");
                    return false;
                }

                if (password.length < 8) {
                    alert("Password must be at least 8 characters long!");
                    return false;
                }
            }
            return true;
        }

        //client-side validation to the form submit
        document.addEventListener("DOMContentLoaded", function () {
            const form = document.getElementById("registrationForm");
            if (form) {
                form.addEventListener("submit", function (e) {
                    if (!validatePasswords()) {
                        e.preventDefault();
                    }
                });
            }
        });
    </script>

</body>
</html>
