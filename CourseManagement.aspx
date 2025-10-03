<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CourseManagement.aspx.cs" Inherits="Mentora.CourseManagement" %>

   
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Manage Courses</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        /* Modal box size कमी करणे */
#editModal .modal-dialog {
    max-width: 450px;   /* इथे width कमी-जास्त करू शकतोस (default lg modal मोठा असतो) */
    margin: 1.75rem auto;
}

/* Modal ला shadow effect */
#editModal .modal-content {
    border-radius: 10px;
    box-shadow: 0 8px 25px skyblue; /* shadow effect */
    border: none;
}

/* Header attractive दिसावा */
#editModal .modal-header {
    border-bottom: none;
    border-radius: 10px 10px 0 0;
}

/* Close button look सुधारला */
#editModal .btn-close {
    filter: invert(1);
}

/* Update button hover effect */
#editModal .btn-primary:hover {
    background-color: skyblue;
}
    </style>
</head>
<body class="bg-light">

<div class="container mt-4">
  <div class="card shadow">
    <div class="card-header bg-primary text-white">
      <h4>Manage Courses</h4>
    </div>
    <div class="card-body">
      <table class="table table-bordered align-middle">
        <thead class="table-light">
          <tr>
            <th>ID</th>
            <th>Course Title</th>
            <th>Category</th>
            <th>Status</th>
            <th width="30%">Actions</th>
          </tr>
        </thead>
        <tbody id="courseTable">
          <tr>
            <td>1</td>
            <td>Web Development Bootcamp</td>
            <td>Programming</td>
            <td><span class="badge bg-success">Published</span></td>
            <td>
              <button class="btn btn-sm btn-primary me-1" data-bs-toggle="modal" data-bs-target="#editModal">Edit</button>
              <button class="btn btn-sm btn-info me-1" data-bs-toggle="modal" data-bs-target="#uploadModal">Upload</button>
              <button class="btn btn-sm btn-warning me-1">Unpublish</button>
              <button class="btn btn-sm btn-danger">Delete</button>
            </td>
          </tr>
          <tr>
            <td>2</td>
            <td>Data Science Basics</td>
            <td>AI / ML</td>
            <td><span class="badge bg-secondary">Draft</span></td>
            <td>
              <button class="btn btn-sm btn-primary me-1" data-bs-toggle="modal" data-bs-target="#editModal">Edit</button>
              <button class="btn btn-sm btn-info me-1" data-bs-toggle="modal" data-bs-target="#uploadModal">Upload</button>
              <button class="btn btn-sm btn-warning me-1">Unpublish</button>
              <button class="btn btn-sm btn-danger">Delete</button>
            </td>
          </tr>
        </tbody>
      </table>
    </div>
  </div>
</div>

<!-- Edit Course Modal -->
<div class="modal fade" id="editModal" tabindex="-1">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header bg-primary text-white">
        <h5 class="modal-title"><i class="fa-solid fa-graduation-cap"></i>Edit Course</center></h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <form id="editCourseForm">
          <div class="mb-3">
            <label class="form-label">Course Title</label>
            <input type="text" class="form-control" id="editTitle">
          </div>
          <div class="mb-3">
            <label class="form-label">Description</label>
            <textarea class="form-control" id="editDesc" rows="3"></textarea>
          </div>
          <div class="mb-3">
            <label class="form-label">Category</label>
            <input type="text" class="form-control" id="editCategory">
          </div>
          <div class="mb-3">
            <label class="form-label">Status</label>
            <select class="form-select" id="editStatus">
              <option>Published</option>
              <option>Draft</option>
              <option>Archived</option>
            </select>
          </div>
          <button type="submit" class="btn btn-success">Update Course</button>
        </form>
      </div>
    </div>
  </div>
</div>

<!-- Upload Materials Modal -->
<div class="modal fade" id="uploadModal" tabindex="-1"> 
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header bg-info text-white">
        <h5 class="modal-title">Upload Course Materials</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <form id="uploadForm">
          <div class="mb-3">
            <label class="form-label">Select File</label>
            <input type="file" class="form-control" multiple>
          </div>
          <button type="submit" class="btn btn-primary">Upload</button>
        </form>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Edit form submit
    document.getElementById("editCourseForm").addEventListener("submit", function (e) {
        e.preventDefault();
        alert("✅ Course Updated Successfully!");
        var modal = bootstrap.Modal.getInstance(document.getElementById("editModal"));
        modal.hide();
    });

    // Upload form submit
    document.getElementById("uploadForm").addEventListener("submit", function (e) {
        e.preventDefault();
        alert("📂 Materials Uploaded Successfully!");
        var modal = bootstrap.Modal.getInstance(document.getElementById("uploadModal"));
        modal.hide();
    });
</script>

</body>
</html>


</body>
</html>
