<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="exprnc_entry.aspx.cs" Inherits="Alumni_ERU.exprnc_entry" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Add Experience | ERU Alumni Portal</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link rel="icon" type="image/x-icon" href="resources/logo_bare.ico" />
    <link rel="stylesheet" href="style.css" />
</head>

<body class="bg-gray-50 bg-main flex flex-col"> 
    <form id="form1" runat="server">
        <!-- Side Navigation -->
        <div class="w-64 text-white sidebar md:fixed h-full z-20 hidden md:block">
            <div class="p-6 flex flex-col items-center">
                <asp:Image ID="imgLogo" runat="server" ImageUrl="resources/logo_bare.png" AlternateText="ERU Logo" class="w-24 h-24 mb-4" />
                <asp:Label ID="lblPortalTitle" runat="server" Text="ERU Alumni Portal" class="text-2xl font-bold text-center" />
                <asp:Label ID="lblUniversityName" runat="server" Text="Egyptian Russian University" class="text-blue-200 text-center" />
            </div>
            <nav>
                <ul class="space-y-3">
                    <li>
                        <asp:HyperLink ID="DashboardLink" runat="server" NavigateUrl="dsply_dsh_brd.aspx"
                            class="flex items-center px-6 py-3 text-white hover:bg-blue-700 transition">
                            <i class="fas fa-tachometer-alt mr-3"></i>Dashboard
                        </asp:HyperLink>
                    </li>

                    <li>
                        <asp:HyperLink ID="QualificationsLink" runat="server" NavigateUrl="dsply_dsh_brd.aspx"
                            class="flex items-center px-6 py-3 text-white hover:bg-blue-700 transition">
                            <i class="fas fa-graduation-cap mr-3"></i>Qualifications
                        </asp:HyperLink>
                    </li>

                    <li>
                        <asp:HyperLink ID="ExperienceLink" runat="server" NavigateUrl="#"
                            class="flex items-center px-6 py-3 text-white bg-blue-900 hover:bg-blue-700 transition"> <!-- Added bg-blue-900 for active state -->
                            <i class="fas fa-briefcase mr-3"></i>Experience
                        </asp:HyperLink>
                    </li>

                    <li>
                        <asp:HyperLink ID="LogoutLink" runat="server" NavigateUrl="index.aspx"
                            class="flex items-center px-6 py-3 text-white hover:bg-blue-700 transition">
                            <i class="fas fa-sign-out-alt mr-3"></i>Logout
                        </asp:HyperLink>
                    </li>

                </ul>
            </nav>
        </div>

       
        <div class="flex flex-col flex-grow w-full"> 

            <!-- Main Content Area -->
           
            <main class="flex-grow md:ml-64 flex flex-col">
                <div class="container mx-auto px-4 py-8 max-w-4xl">

                    <!-- Mobile Menu Button (hidden on larger screens) -->
                
                    <button id="mobileMenuBtn" class="md:hidden fixed top-4 left-4 z-50 bg-indigo-600 text-white p-3 rounded-full shadow-lg">
                        <i class="fas fa-bars"></i>
                    </button>

                    <!-- Header -->
                  
                    <header class="text-center mb-4 fade-in mt-8 md:mt-4">
                        <h1 class="text-4xl font-bold text-red-700 mb-3">Career Experience Tracker</h1>
                        <p class="text-lg text-white">Document your career journey beyond university</p>
                        <div class="w-24 h-1 bg-red-500 mx-auto mt-4 rounded-full"></div>
                    </header>

                    <div class="max-w-3xl mx-auto bg-white rounded-xl shadow-md overflow-hidden">

                        <!-- Form Content -->
                        <div class="p-6">
                            <!-- Experience Type -->
                            <div class="mb-8">
                                <asp:Label runat="server" class="block text-gray-700 font-medium mb-3" Text="Experience type" />
                                <div class="flex border rounded-lg overflow-hidden">
                                    <button type="button" id="btnTrainingTab" class="experience-tab active flex-1 py-3 px-4 text-center border-r font-medium transition" data-type="training" onclick="setExperienceType('training')">
                                        <i class="fas fa-chalkboard-teacher mr-2"></i> Training
                                    </button>
                                    <button type="button" id="btnJobTab" class="experience-tab flex-1 py-3 px-4 text-center font-medium transition" data-type="job" onclick="setExperienceType('job')">
                                        <i class="fas fa-briefcase mr-2"></i> Job
                                    </button>
                                </div>
                                <asp:HiddenField ID="hdnExperienceType" runat="server" Value="training" />
                            </div>

                            <!-- Date Range -->
                            <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-8">
                                <div>
                                    <asp:Label runat="server" AssociatedControlID="txtStartDate" class="block text-gray-700 font-medium mb-2" Text="Start date" />
                                    <div class="relative">
                                        <asp:TextBox ID="txtStartDate" runat="server" TextMode="Date" class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:border-blue-500" />
                                        
                                    </div>
                                </div>
                                <div>
                                    <asp:Label runat="server" AssociatedControlID="txtEndDate" class="block text-gray-700 font-medium mb-2" Text="End date" />
                                    <div class="relative">
                                        <asp:TextBox ID="txtEndDate" runat="server" TextMode="Date" class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:border-blue-500" />
                                        
                                    </div>
                                </div>
                            </div>

                            <!-- Organization Information -->
                            <div>
                                <h3 class="text-xl font-semibold text-gray-800 mb-6 flex items-center">
                                    <i class="fas fa-building mr-2 text-blue-600"></i> Organization Information
                                </h3>

                                <div class="space-y-6">
                                    <!-- Organization Sector -->
                                    <div>
                                        <asp:Label runat="server" AssociatedControlID="ddlOrgSector" class="block text-gray-700 font-medium mb-2" Text="Organization Sector" />
                                        <asp:DropDownList ID="ddlOrgSector" runat="server" class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:border-blue-500">
                                            <asp:ListItem Text="Select sector" Value="" Selected="True" />
                                            <asp:ListItem Text="Education" Value="education" />
                                            <asp:ListItem Text="Healthcare" Value="healthcare" />
                                            <asp:ListItem Text="Technology" Value="technology" />
                                            <asp:ListItem Text="Finance" Value="finance" />
                                            <asp:ListItem Text="Government" Value="government" />
                                            <asp:ListItem Text="Other" Value="other" />
                                        </asp:DropDownList>
                                    </div>

                                    <!-- Organization Name -->
                                    <div>
                                        <asp:Label runat="server" AssociatedControlID="txtOrgName" class="block text-gray-700 font-medium mb-2" Text="Organization Name" />
                                        <asp:TextBox ID="txtOrgName" runat="server" class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:border-blue-500" placeholder="Enter organization name" />
                                    </div>

                                    <!-- Organization Address -->
                                    <div>
                                        <asp:Label runat="server" AssociatedControlID="txtOrgAddress" class="block text-gray-700 font-medium mb-2" Text="Organization Address" />
                                        <asp:TextBox ID="txtOrgAddress" runat="server" TextMode="MultiLine" Rows="2" class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:border-blue-500" placeholder="Enter full address" />
                                    </div>

                                    <!-- Organization Phone -->
                                    <div>
                                        <asp:Label runat="server" AssociatedControlID="txtOrgPhone" class="block text-gray-700 font-medium mb-2" Text="Organization Phone" />
                                        <div class="flex">
                                            <asp:DropDownList ID="ddlCountryCode" runat="server" class="px-4 py-2 border rounded-l-lg focus:outline-none focus:border-blue-500 bg-gray-50 w-24">
                                                <asp:ListItem Text="+20" Value="+20" Selected="True" />
                                                <asp:ListItem Text="+966" Value="+966" />
                                                <asp:ListItem Text="+971" Value="+971" />
                                                <asp:ListItem Text="+1" Value="+1" />
                                            </asp:DropDownList>
                                            <asp:TextBox ID="txtOrgPhone" runat="server" TextMode="Phone" class="flex-1 px-4 py-2 border-t border-b border-r rounded-r-lg focus:outline-none focus:border-blue-500" placeholder="Phone number" />
                                        </div>
                                    </div>

                                    <!-- Other Info -->
                                    <div>
                                        <asp:Label runat="server" AssociatedControlID="txtOtherInfo" class="block text-gray-700 font-medium mb-2" Text="Other Info" />
                                        <asp:TextBox ID="txtOtherInfo" runat="server" TextMode="MultiLine" Rows="3" class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:border-blue-500" placeholder="Additional information about your experience" />
                                    </div>
                                </div>
                            </div>

                            <!-- Save Button -->
                            <div class="mt-10 text-center">
                                <asp:Button ID="btnSave" runat="server" class="gradient-bg-btn text-white font-bold py-3 px-6 rounded-lg hover:opacity-90 transition" Text="Save Experience" OnClick="btnSave_Click" />
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Footer -->
                <footer class="mt-auto p-6"> 
                    <div class="container mx-auto px-4 text-center text-gray-500 text-sm">
                        <p>© 2023 Alumni Network. All rights reserved.</p>
                        <div class="mt-2 flex justify-center space-x-4">
                            <asp:HyperLink ID="lnkFacebook" runat="server" NavigateUrl="#" class="hover:text-indigo-600">
                                <i class="fab fa-facebook"></i>
                            </asp:HyperLink>
                            <asp:HyperLink ID="lnkTwitter" runat="server" NavigateUrl="#" class="hover:text-indigo-600">
                                <i class="fab fa-twitter"></i>
                            </asp:HyperLink>
                            <asp:HyperLink ID="lnkLinkedIn" runat="server" NavigateUrl="#" class="hover:text-indigo-600">
                                <i class="fab fa-linkedin"></i>
                            </asp:HyperLink>
                            <asp:HyperLink ID="lnkInstagram" runat="server" NavigateUrl="#" class="hover:text-indigo-600">
                                <i class="fab fa-instagram"></i>
                            </asp:HyperLink>
                        </div>
                    </div>
                </footer>
            </main>

        </div> 

    </form>

    <script>
        // Mobile Menu Toggle
        const mobileMenuBtn = document.getElementById('mobileMenuBtn');
        const sideNav = document.querySelector('.sidebar');

        mobileMenuBtn.addEventListener('click', function (e) {
            e.stopPropagation();
            // Toggle the 'hidden' class to show/hide the sidebar on mobile
            sideNav.classList.toggle('hidden'); 
        });

        // Close menu when clicking outside on mobile
        document.addEventListener('click', function (e) {
            // Check if sidebar is visible (not hidden) and click is outside
            if (!sideNav.classList.contains('hidden') && 
                !sideNav.contains(e.target) &&
                e.target !== mobileMenuBtn) { 
                sideNav.classList.add('hidden'); 
            }
        });

        // Experience Type Toggle
        function setExperienceType(type) {
            // Remove active class from all tabs
            document.querySelectorAll('.experience-tab').forEach(tab => {
                tab.classList.remove('active');
            });

            // Add active class to clicked tab
            if (type === 'training') {
                document.getElementById('btnTrainingTab').classList.add('active');
            } else {
                document.getElementById('btnJobTab').classList.add('active');
            }

            // Update hidden field value
            document.getElementById('<%= hdnExperienceType.ClientID %>').value = type;
        }

        // Initialize experience type tabs
        document.addEventListener('DOMContentLoaded', function () {
            const experienceTabs = document.querySelectorAll('.experience-tab');
            experienceTabs.forEach(tab => {
                tab.addEventListener('click', function () {
                    const selectedType = this.getAttribute('data-type');
                    setExperienceType(selectedType);
                });
            });
        });

        
    </script>
</body>
</html>