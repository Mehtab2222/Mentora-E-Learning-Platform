<%@ Page Language="C#" AutoEventWireup="true" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create New Course - Mentora</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        /* Styles remain the same as your previous version */
    </style>
</head>
<body class="bg-slate-100 font-sans">
    <div class="flex min-h-screen">
        <!-- Sidebar Navigation (links updated for consistency) -->
        <aside class="w-64 bg-white shadow-md flex-shrink-0">
            <div class="p-6 flex items-center space-x-3">
                <i class="fas fa-graduation-cap text-3xl text-purple-600"></i>
                <span class="text-2xl font-bold text-gray-800">Mentora</span>
            </div>
            <nav class="mt-6">
                <a href="./InstructorDashboard.aspx" class="flex items-center px-6 py-3 text-gray-600 hover:bg-slate-50">
                    <i class="fas fa-tachometer-alt w-6 text-center"></i><span class="ml-4">Dashboard</span>
                </a>
                <a href="./CreateCourse.aspx" class="flex items-center px-6 py-3 bg-purple-100 text-purple-700 font-semibold border-r-4 border-purple-600">
                    <i class="fas fa-plus-circle w-6 text-center"></i><span class="ml-4">Create Course</span>
                </a>
                <a href="./MyCourses.aspx" class="flex items-center px-6 py-3 text-gray-600 hover:bg-slate-50">
                    <i class="fas fa-book-open w-6 text-center"></i><span class="ml-4">My Courses</span>
                </a>
                <a href="./CreateAssignment.aspx" class="flex items-center px-6 py-3 text-gray-600 hover:bg-slate-50">
                    <i class="fas fa-tasks w-6 text-center"></i><span class="ml-4">Assignments</span>
                </a>
                <a href="./CreateQuiz.aspx" class="flex items-center px-6 py-3 text-gray-600 hover:bg-slate-50">
                    <i class="fas fa-question-circle w-6 text-center"></i><span class="ml-4">Quizzes</span>
                </a>
                 <a href="#" class="flex items-center px-6 py-3 text-gray-600 hover:bg-slate-50">
                    <i class="fas fa-chart-line w-6 text-center"></i><span class="ml-4">Student Analytics</span>
                </a>
            </nav>
            <div class="absolute bottom-0 w-64 p-6">
                <a href="#" class="flex items-center text-gray-600 hover:text-purple-600">
                    <i class="fas fa-sign-out-alt w-6 text-center"></i><span class="ml-4">Logout</span>
                </a>
            </div>
        </aside>

        <!-- Main Content Area -->
        <main class="flex-1 p-8 overflow-y-auto">
            <!-- Header (remains the same) -->
            <header class="flex justify-between items-center mb-8">
                <!-- ... header content ... -->
            </header>

            <div>
                <h1 class="text-3xl font-bold text-gray-800 mb-6">Create a New Course</h1>
                
                <div class="bg-white p-8 rounded-xl shadow-md">
                    <!-- UPDATED: The form now posts to SaveCourse.aspx and handles file uploads -->
                    <form action="SaveCourse.aspx" method="post" enctype="multipart/form-data">
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                            
                            <div>
                                <label for="courseTitle" class="block text-sm font-medium text-gray-700 mb-1">Course Title</label>
                                <!-- UPDATED: Added name attribute -->
                                <input type="text" id="courseTitle" name="courseTitle" placeholder="e.g., Introduction to Web Development" class="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500" required>
                            </div>
                            
                            <div>
                                <label for="courseCategory" class="block text-sm font-medium text-gray-700 mb-1">Course Category</label>
                                <!-- UPDATED: Added name attribute -->
                                <select id="courseCategory" name="courseCategory" class="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
                                    <option>Web Development</option>
                                    <option>Data Science</option>
                                    <option>Digital Marketing</option>
                                    <option>Graphic Design</option>
                                    <option>Project Management</option>
                                </select>
                            </div>

                            <div class="md:col-span-2">
                                <label for="courseDescription" class="block text-sm font-medium text-gray-700 mb-1">Course Description</label>
                                <!-- UPDATED: Added name attribute -->
                                <textarea id="courseDescription" name="courseDescription" rows="5" placeholder="Provide a detailed description of your course..." class="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500"></textarea>
                            </div>

                            <div>
                                <label for="courseLevel" class="block text-sm font-medium text-gray-700 mb-1">Course Level</label>
                                <!-- UPDATED: Added name attribute -->
                                <select id="courseLevel" name="courseLevel" class="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
                                    <option>Beginner</option>
                                    <option>Intermediate</option>
                                    <option>Advanced</option>
                                    <option>All Levels</option>
                                </select>
                            </div>

                             <div>
                                <label for="coursePrice" class="block text-sm font-medium text-gray-700 mb-1">Course Price ($)</label>
                                <!-- UPDATED: Added name attribute -->
                                <input type="number" id="coursePrice" name="coursePrice" placeholder="e.g., 99.99" min="0" step="0.01" class="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500" required>
                            </div>
                            
                            <div class="md:col-span-2">
                                <label for="courseThumbnail" class="block text-sm font-medium text-gray-700 mb-1">Course Thumbnail</label>
                                <!-- UPDATED: Added name attribute -->
                                <input type="file" id="courseThumbnail" name="courseThumbnail" class="w-full text-sm text-gray-500 border border-gray-300 rounded-md cursor-pointer focus:outline-none focus:ring-2 focus:ring-purple-500">
                            </div>
                        </div>

                        <div class="mt-8 text-right">
                            <button type="submit" class="bg-purple-600 text-white font-semibold px-6 py-3 rounded-md hover:bg-purple-700">
                                <i class="fas fa-check-circle mr-2"></i> Create Course
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </main>
    </div>
</body>
</html>

