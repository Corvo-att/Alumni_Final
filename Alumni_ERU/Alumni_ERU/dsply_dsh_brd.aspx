<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="dsply_dsh_brd.aspx.cs" Inherits="Alumni_ERU.dsply_dsh_brd" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>ERU Alumni Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link
        rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link rel="icon" type="image/x-icon" href="resources/logo_bare.ico" />
    <link rel="stylesheet" href="style.css" />
</head>
<body class="bg-main flex flex-col md:flex-row min-h-screen">
    <form id="form1" runat="server" class="flex flex-col md:flex-row w-full min-h-screen">
        <!-- Side Navigation -->
        <div class="w-full md:w-64 text-white sidebar md:fixed md:h-full z-20">
            <div class="p-6 flex flex-col items-center">
                <img
                    src="resources/logo_bare.png"
                    alt="ERU Logo"
                    class="w-24 h-24 mb-4" />
                <h1 class="text-2xl font-bold text-center">ERU Alumni Portal</h1>
                <p class="text-blue-200 text-center text-sm">Egyptian Russian University</p>
            </div>
            <nav>
                <ul class="space-y-3 px-2 pb-4">
                    <li>
                        <a href="dsh_brd.html"
                            class="flex items-center px-6 py-3 text-white hover:bg-blue-700 transition rounded-lg">
                            <i class="fas fa-tachometer-alt mr-3"></i>Profile</a>
                    </li>
                    <li>
                        <a href="dsh_brd.aspx"
                            class="flex items-center px-6 py-3 text-white hover:bg-blue-700 transition rounded-lg">
                            <i class="fas fa-graduation-cap mr-3"></i>Qualifications</a>
                    </li>
                    <li>
                        <a href="dsh_brd.aspx"
                            class="flex items-center px-6 py-3 text-white hover:bg-blue-700 transition rounded-lg">
                            <i class="fas fa-briefcase mr-3"></i>Experience</a>
                    </li>
                    <li>
                        <a href="index.aspx"
                            class="flex items-center px-6 py-3 text-white hover:bg-blue-700 transition rounded-lg">
                            <i class="fas fa-sign-out-alt mr-3"></i>Logout</a>
                    </li>

                </ul>
            </nav>
        </div>

        <!-- Main Content -->
        <main class="flex-1 md:ml-0 md:pl-64 pt-16 md:pt-0 w-full">
            <div class="p-4 md:p-6 w-full">
                <div class="max-w-7xl mx-auto w-full">

                    <div class="container mx-auto max-w-4xl w-full px-2 md:px-0">
                        <!-- Mobile Menu Button -->
                        <button id="mobileMenuBtn" class="md:hidden fixed top-4 left-4 z-30 bg-indigo-600 text-white p-3 rounded-full shadow-lg">
                            <i class="fas fa-bars"></i>
                        </button>

                        <!-- Header -->
                        <header class="text-center mb-8 md:mb-12 fade-in mt-4 md:mt-8">
                            <h1 class="text-3xl md:text-4xl font-bold text-red-700 mb-2 md:mb-3">Alumni Information</h1>
                            <p class="text-base md:text-lg text-white">Your journey continues beyond graduation</p>
                            <div class="w-20 md:w-24 h-1 bg-red-500 mx-auto mt-3 md:mt-4 rounded-full"></div>
                        </header>

                        <!-- Personal Information Card -->
                        <div class="bg-white rounded-lg shadow-md p-4 md:p-6 mb-6 md:mb-8 w-full">
                            <div class="flex justify-between items-center mb-4">
                                <h2 class="text-lg md:text-xl font-semibold text-gray-800">
                                    <i class="fas fa-user-circle mr-2"></i>Personal Information
                                </h2>
                            </div>

                            <div class="grid grid-cols-1 md:grid-cols-2 gap-3 md:gap-4 w-full">
                                <div class="flex flex-wrap items-center py-1">
                                    <span class="font-medium text-gray-700 w-full md:w-40 mb-1 md:mb-0 md:mr-2">National ID:</span>
                                    <asp:Label ID="lblNationalId" runat="server" class="text-gray-900 flex-1 min-w-0" Text="Not provided"></asp:Label>
                                </div>
                                <div class="flex flex-wrap items-center py-1">
                                    <span class="font-medium text-gray-700 w-full md:w-40 mb-1 md:mb-0 md:mr-2">Email:</span>
                                    <asp:Label ID="lblEmail" runat="server" class="text-gray-900 flex-1 min-w-0" Text="Not provided"></asp:Label>
                                </div>
                                <div class="flex flex-wrap items-center py-1">
                                    <span class="font-medium text-gray-700 w-full md:w-40 mb-1 md:mb-0 md:mr-2">Academic ID:</span>
                                    <asp:Label ID="lblAcademicId" runat="server" class="text-gray-900 flex-1 min-w-0" Text="Not provided"></asp:Label>
                                </div>
                                <div class="flex flex-wrap items-center py-1">
                                    <span class="font-medium text-gray-700 w-full md:w-40 mb-1 md:mb-0 md:mr-2">Address:</span>
                                    <asp:Label ID="lblAddress" runat="server" class="text-gray-500 italic flex-1 min-w-0 truncate" Text="Not provided"></asp:Label>

                                </div>
                                <div class="flex flex-wrap items-center py-1">
                                    <span class="font-medium text-gray-700 w-full md:w-40 mb-1 md:mb-0 md:mr-2">Phone Number:</span>
                                    <asp:Label ID="lblPhone" runat="server" class="text-gray-500 italic flex-1 min-w-0 truncate" Text="Not provided"></asp:Label>

                                </div>
                                <div class="flex flex-wrap items-center py-1">
                                    <span class="font-medium text-gray-700 w-full md:w-40 mb-1 md:mb-0 md:mr-2">Birth Date:</span>
                                    <asp:Label ID="lblBirthDate" runat="server" class="text-gray-500 italic flex-1 min-w-0" Text="Not provided"></asp:Label>

                                </div>
                            </div>
                        </div>

                        <!-- Academic Information Card -->
                        <div class="bg-white rounded-lg shadow-md p-4 md:p-6 mb-6 md:mb-8 w-full">
                            <div class="flex flex-col md:flex-row justify-between md:items-center mb-4 gap-3">
                                <h2 class="text-lg md:text-xl font-semibold text-gray-800">
                                    <i class="fas fa-graduation-cap mr-2"></i>Academic Information
                                </h2>
                            </div>

                            <div class="grid grid-cols-1 md:grid-cols-2 gap-3 md:gap-4 w-full">
                                <div class="flex flex-wrap items-center py-1">
                                    <span class="font-medium text-gray-700 w-full md:w-40 mb-1 md:mb-0 md:mr-2">Graduation Year:</span>
                                    <asp:Label ID="lblGradYear" runat="server" class="text-gray-900 flex-1 min-w-0" Text="Not provided"></asp:Label>

                                </div>
                                <div class="flex flex-wrap items-center py-1">
                                    <span class="font-medium text-gray-700 w-full md:w-40 mb-1 md:mb-0 md:mr-2">Bachelor's Degree:</span>
                                    <asp:Label ID="lblBachelorDegree" runat="server" class="text-gray-900 flex-1 min-w-0" Text="Not provided"></asp:Label>

                                </div>
                                <div class="flex flex-wrap items-center py-1">
                                    <span class="font-medium text-gray-700 w-full md:w-40 mb-1 md:mb-0 md:mr-2">Graduation Major:</span>
                                    <asp:Label ID="lblGradMajor" runat="server" class="text-gray-900 flex-1 min-w-0" Text="Not provided"></asp:Label>

                                </div>
                                <div class="flex flex-wrap items-center py-1">
                                    <span class="font-medium text-gray-700 w-full md:w-40 mb-1 md:mb-0 md:mr-2">Graduation Project Title:</span>
                                    <asp:Label ID="lblGradProject" runat="server" class="text-gray-900 flex-1 min-w-0" Text="Not provided"></asp:Label>

                                </div>
                            </div>
                        </div>

                        <!-- Work & Training Experience -->
                        <div class="bg-white rounded-lg shadow-md p-4 md:p-6 w-full">
                            <div class="flex flex-col md:flex-row justify-between md:items-center mb-4 gap-3">
                                <h2 class="text-lg md:text-xl font-semibold text-gray-800">
                                    <i class="fas fa-briefcase mr-2"></i>Work & Training Experience
                                </h2>
                                <a href="exprnc_entry.html" class="bg-blue-600 hover:bg-blue-700 text-white px-3 py-2 md:px-4 md:py-2 rounded-md transition text-center text-sm md:text-base">
                                    <i class="fas fa-plus mr-1 md:mr-2"></i>Add Experience
                                </a>
                            </div>

                            <!-- Experience Cards -->
                            <div class="space-y-4">
                                <asp:Repeater ID="rptExperience" runat="server">
                                    <ItemTemplate>
                                        <div class="experience-card border border-gray-200 rounded-lg p-4 transition">
                                            <div class="flex flex-col md:flex-row justify-between md:items-start gap-2">
                                                <div>
                                                    <h3 class="font-semibold text-lg"><%# Eval("org_name") %></h3>
                                                    <p class="text-blue-600 text-sm"><%# Convert.ToBoolean(Eval("job_type")) ? "Full-Time" : "Internship" %></p>
                                                </div>
                                                <span class="bg-green-100 text-green-800 text-xs px-2 py-1 rounded whitespace-nowrap">
                                                    <%# Eval("j_strt_date") %> - <%# Eval("j_end_date") %>
                                                </span>
                                            </div>
                                            <div class="mt-3 grid grid-cols-1 md:grid-cols-2 gap-2">
                                                <div class="flex items-start">
                                                    <i class="fas fa-building mr-2 text-gray-500 mt-1 flex-shrink-0"></i>
                                                    <span class="text-sm"><%# Eval("org_addrs") %></span>
                                                </div>
                                                <div class="flex items-start">
                                                    <i class="fas fa-map-marker-alt mr-2 text-gray-500 mt-1 flex-shrink-0"></i>
                                                    <span class="text-sm"><%# Eval("org_addrs") %></span>
                                                    <!-- Assuming this is location -->
                                                </div>
                                                <div class="flex items-start">
                                                    <i class="fas fa-phone mr-2 text-gray-500 mt-1 flex-shrink-0"></i>
                                                    <span class="text-sm"><%# Eval("org_phone") %></span>
                                                </div>
                                                <div class="flex items-start">
                                                    <i class="fas fa-info-circle mr-2 text-gray-500 mt-1 flex-shrink-0"></i>
                                                    <span class="text-sm"><%# String.IsNullOrEmpty(Eval("other_info").ToString()) ? "-" : Eval("other_info") %></span>
                                                </div>
                                            </div>
                                            <div class="mt-3 flex justify-end">
                                                <asp:Button ID="btnDelete" runat="server" Text="Delete"
                                                    CssClass="text-red-500 hover:text-red-700 border-0 bg-transparent cursor-pointer text-sm"
                                                    CommandArgument='<%# Eval("job_id") %>'
                                                    OnClick="btnDelete_Click"
                                                    OnClientClick="return confirm('Are you sure you want to delete this experience?');" />
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </div>

                        <!-- Footer -->
                        <footer class="p-4 md:p-6 mt-8">
                            <div class="container mx-auto text-center text-gray-500 text-xs md:text-sm">
                                <p>© 2023 Alumni Network. All rights reserved.</p>
                                <div class="mt-3 flex justify-center space-x-4 text-lg">
                                    <a href="#" class="hover:text-indigo-600"><i class="fab fa-facebook"></i></a>
                                    <a href="#" class="hover:text-indigo-600"><i class="fab fa-twitter"></i></a>
                                    <a href="#" class="hover:text-indigo-600"><i class="fab fa-linkedin"></i></a>
                                    <a href="#" class="hover:text-indigo-600"><i class="fab fa-instagram"></i></a>
                                </div>
                            </div>
                        </footer>
                    </div>
                </div>
            </div>
        </main>
    </form>

    <script>
        // Mobile Menu Toggle
        const mobileMenuBtn = document.getElementById('mobileMenuBtn');
        const sideNav = document.querySelector('.sidebar');

        // Ensure sidebar is hidden by default on small screens
        const hideSidebar = () => {
            if (window.innerWidth < 768) {
                sideNav.classList.remove('active');
                sideNav.classList.add('hidden');
                sideNav.classList.remove('block');
            } else {
                sideNav.classList.remove('hidden');
                sideNav.classList.add('block');
            }
        };

        // Initial check
        hideSidebar();
        window.addEventListener('resize', hideSidebar);

        mobileMenuBtn.addEventListener('click', function (e) {
            e.stopPropagation();
            sideNav.classList.toggle('hidden');
            sideNav.classList.toggle('block');
        });

        // Close menu when clicking outside on mobile
        document.addEventListener('click', function (e) {
            if (window.innerWidth < 768 && !sideNav.classList.contains('hidden') && !sideNav.contains(e.target) && e.target !== mobileMenuBtn) {
                sideNav.classList.add('hidden');
                sideNav.classList.remove('block');
            }
        });
    </script>
</body>
</html>
