<?php
// Full page with Tailwind, trigger button, and modal
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Add Staff Modal Demo</title>
  <!-- Tailwind CDN -->
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen flex flex-col items-center justify-center">
  <button onclick="document.getElementById('addStaffModal').style.display='flex'" class="px-6 py-2 rounded-md bg-gradient-to-r from-indigo-500 to-purple-600 text-white font-bold shadow hover:from-indigo-600 hover:to-purple-700 transition mb-8">
    Open Add Staff Modal
  </button>

  <div id="addStaffModal" class="fixed inset-0 bg-black/45 z-[1000] flex items-center justify-center" style="display:none;">
    <div class="bg-white rounded-xl w-full max-w-md overflow-hidden shadow-2xl">
      <!-- Header -->
      <div class="bg-gradient-to-r from-indigo-500 to-purple-400 px-7 pt-7 pb-5">
        <h2 class="text-white m-0 mb-1 text-[22px] font-bold">Add Staff</h2>
        <p class="text-white/80 m-0 text-sm">Manage your staff directory</p>
      </div>
      <!-- Form -->
      <div class="px-7 py-6">
        <div class="mb-4">
          <label class="block text-sm font-semibold mb-1.5">First Name</label>
          <input type="text" placeholder="Enter first name" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm outline-none focus:ring-2 focus:ring-indigo-400" />
        </div>
        <div class="mb-4">
          <label class="block text-sm font-semibold mb-1.5">Middle Name</label>
          <input type="text" placeholder="Enter middle name (optional)" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm outline-none focus:ring-2 focus:ring-indigo-400" />
        </div>
        <div class="mb-6">
          <label class="block text-sm font-semibold mb-1.5">Last Name</label>
          <input type="text" placeholder="Enter last name" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm outline-none focus:ring-2 focus:ring-indigo-400" />
        </div>
        <!-- Buttons -->
        <div class="flex justify-between">
          <button onclick="document.getElementById('addStaffModal').style.display='none'" class="bg-green-500 hover:bg-green-600 text-white px-5 py-2 rounded-lg font-semibold text-sm transition">+ Add</button>
          <button onclick="alert('Saved!')" class="bg-indigo-500 hover:bg-indigo-600 text-white px-5 py-2 rounded-lg font-semibold text-sm transition">💾 Save</button>
        </div>
      </div>
    </div>
  </div>
</body>
</html>
