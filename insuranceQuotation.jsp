<%-- 
    Document   : insuranceQuotation
    Created on : 21 Apr 2026, 7:48:32 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="style.css">
    <meta charset="UTF-8">
    <title>Insurance Quotation</title>
</head>
<body>
    <div class="container">
        <div class="card">
            <h2 class="form-title">Insurance Quotation Form</h2>
            <form action="processInsuranceQuo.jsp" method="POST">
                <div class="form-group">
                    <label>IC Number:</label>
                    <input type="text" name="icno" required>
                </div>

                <div class="form-group">
                    <label>Name:</label>
                    <input type="text" name="name" required>
                </div>

                <div class="form-group">
                    <label>Coverage Type:</label>
                    <select name="coverage">
                        <option value="comprehensive">Comprehensive (5%)</option>
                        <option value="thirdParty">Third Party (3%)</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Vehicle Price (RM):</label>
                    <input type="number" name="price" required>
                </div>

                <div class="form-group">
                    <label>NCD (e.g., 0.25 for 25%):</label>
                    <input type="number" name="ncd" step="0.01" min="0" max="1" required>
                </div>

                <div class="button-group">
                    <button type="submit" class="btn btn-submit">Get Quote</button>
                    <button type="reset" class="btn btn-cancel">Reset</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>