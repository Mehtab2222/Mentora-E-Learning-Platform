<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="InstructorProfile.aspx.cs" Inherits="Mentora.InstructorProfile1" %>


<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    
    
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Instructor Profile</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background-color: skyblue;
    }
    .profile-card {
      max-width: 600px;
      margin: 30px auto;
      border-radius: 15px;
      box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
      background: #fff;
      padding :30px;
    }
    .profile-header {
      background: linear-gradient(45deg, #007bff, #00c6ff);
      color: black;
      border-radius: 15px 15px 0 0;
      padding: 70px;
      text-align: center;
    }
    .profile-img {
      width: 150px;
      height: 150px;
      border-radius: 50%;
      border: 5px solid #fff;
      margin-top: -75px;
      object-fit: cover;
    }
  </style>
</head>
<body>

<div class="profile-card">
  <!-- Header -->
  <div class="profile-header">
    <h2>Instructor Profile</h2>
  </div>

  <!-- Body -->
  <div class="card-body text-center">

    <img id="profilePhoto" src="elearning-1.0.0/img/team-1.jpg" class="profile-img" alt="Instructor">
    <h3 class="mt-3" id="profileName">Dr. Rajesh Sharma</h3>
    <p class="text-muted" id="profileTitle">Senior Instructor | Web Development</p>
    <button class="btn btn-primary btn-sm" data-bs-toggle="modal" data-bs-target="#editProfileModal">Edit Profile</button>
  </div>

  <div class="card-body">
    <!--<h5>About</h5>
    <p id="profileAbout">I have 10+ years of teaching experience in Web Development, Python, and Cloud Computing.</p>-->

    <hr>
    <h5>Contact Info</h5>
    <ul class="list-unstyled">
      <li><strong>Email:</strong> <span id="profileEmail">rajesh@example.com</span></li>
      <li><strong>Phone:</strong> <span id="profilePhone">+91 9876543210</span></li>
      <li><strong>Qualification:</strong> <span id="profileQual">M.Tech in Computer Science</span></li>
    </ul>
  </div>
</div>

<!-- Edit Profile Modal -->
<div class="modal fade" id="editProfileModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header bg-primary text-white">
        <h5 class="modal-title">Edit Profile</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <form id="editProfileForm">
          <div class="row mb-3">
            <div class="col-md-6">
              <label class="form-label">Full Name</label>
              <input type="text" id="editName" class="form-control" value="Dr. Rajesh Sharma">
            </div>
            <div class="col-md-6">
              <label class="form-label">Title / Position</label>
              <input type="text" id="editTitle" class="form-control" value="Senior Instructor | Web Development">
            </div>
          </div>
         <!-- <div class="mb-3">
            <label class="form-label">About</label>
            <textarea id="editAbout" class="form-control" rows="3">I have 10+ years of teaching experience in Web Development, Python, and Cloud Computing.</textarea>
          </div>-->
          <div class="row mb-3">
            <div class="col-md-6">
              <label class="form-label">Email</label>
              <input type="email" id="editEmail" class="form-control" value="rajesh@example.com">
            </div>
            <div class="col-md-6">
              <label class="form-label">Phone</label>
              <input type="text" id="editPhone" class="form-control" value="+91 9876543210">
            </div>
          </div>
          <div class="mb-3">
            <label class="form-label">Qualification</label>
            <input type="text" id="editQual" class="form-control" value="M.Tech in Computer Science">
          </div>
          <div class="mb-3">
            <label class="form-label">Profile Photo URL</label>
            <input type="text" id="editPhoto" class="form-control" value="https://via.placeholder.com/150">
          </div>
        </form>
      </div>
      <div class="modal-footer">
        <button class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
        <button class="btn btn-success" onclick="updateProfile()">Save Changes</button>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
  function updateProfile() {
    // Update text fields
    document.getElementById("profileName").innerText = document.getElementById("editName").value;
    document.getElementById("profileTitle").innerText = document.getElementById("editTitle").value;
    document.getElementById("profileAbout").innerText = document.getElementById("editAbout").value;
    document.getElementById("profileEmail").innerText = document.getElementById("editEmail").value;
    document.getElementById("profilePhone").innerText = document.getElementById("editPhone").value;
    document.getElementById("profileQual").innerText = document.getElementById("editQual").value;
    document.getElementById("profilePhoto").src = document.getElementById("editPhoto").value;

    // Close modal
    var modal = bootstrap.Modal.getInstance(document.getElementById('editProfileModal'));
    modal.hide();
  }
</script>
</body>
</html>


</body>
</html>
