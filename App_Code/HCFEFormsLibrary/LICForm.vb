Imports System.Collections.Generic
Imports System.Data
Imports System.Data.SqlClient
Imports System.Linq
Imports System.Reflection
Imports CompassCC.CCCSystem.CCCCommon
Imports HartlepoolCollege.HCFEPSWebEnrolmentLibrary
Imports Microsoft.VisualBasic

Namespace HartlepoolCollege
    Partial Public Class HCFEFormsLibrary

        Public Class LICForm

            Public Class LICData
                Inherits BaseFormData

                Property DateFormCompleted As DateTime
                Property AcademicYearID As String
                Property FirstForename As String
                Property Surname As String
                Property RefNo As String
                Property StudentSignature As Byte()
                Property DateOfBirth As DateTime
                Property IsWBL As Boolean?
                Property CourseCode As String
                Property IsRegisteredDisabled As Boolean?
                Property HasEHCPlan As Boolean?
                Property DisabilityCategories As String
                Property MedicalCategories As String
                Property HasEpiPen As Boolean = Nothing
                Property ReceivingMedicalAttentionMedication As Boolean?
                Property IsPregnant As Boolean?
                Property OtherMedicalInfo As String
                Property ConsentToContactPG18Plus As Boolean?
                Property NoOfEmergencyContacts As Integer?
                Property Contact1TypeID As Integer
                Property Contact1FirstName As String
                Property Contact1Surname As String
                Property Contact1AddressLine1 As String
                Property Contact1AddressLine2 As String
                Property Contact1AddressLine3 As String
                Property Contact1AddressLine4 As String
                Property Contact1PostcodeOut As String
                Property Contact1PostcodeIn As String
                Property Contact1Tel As String
                Property Contact1MobileTel As String
                Property Contact1Email As String
                Property Contact1RelationshipID As Integer?
                Property Contact1IsLivingWithContact As Boolean?
                Property Contact1AgreeToPGSMS As Boolean?
                Property Contact1ConsentForVisits As Boolean?
                Property Contact1Signature As Byte()
                Property Contact2TypeID As Integer?
                Property Contact2FirstName As String
                Property Contact2Surname As String
                Property Contact2AddressLine1 As String
                Property Contact2AddressLine2 As String
                Property Contact2AddressLine3 As String
                Property Contact2AddressLine4 As String
                Property Contact2PostcodeOut As String
                Property Contact2PostcodeIn As String
                Property Contact2Tel As String
                Property Contact2MobileTel As String
                Property Contact2Email As String
                Property Contact2RelationshipID As Integer?
                Property Contact2IsLivingWithContact As Boolean?
                Property Contact2AgreeToPGSMS As Boolean?
                Property Contact2Signature As Byte()

                ''' <summary>
                ''' Commits the class data to the database
                ''' </summary>
                Public Sub WriteToDB()

                    Dim strColumns As String = String.Empty
                    Dim strParameters As String = String.Empty

                    Dim arrColumns As String() = GenerateColumnList.ToArray()
                    Dim lstData As List(Of Object) = GeneratePropertyData()

                    'For every column, populate the query string with the columns and parameters
                    For i As Integer = 0 To arrColumns.Count - 1
                        'If not the last column, add a comma
                        If Not i = arrColumns.Count - 1 Then
                            strColumns &= String.Concat(arrColumns(i), ", ")
                            strParameters &= String.Concat("@", arrColumns(i), ", ")
                        Else
                            strColumns &= arrColumns(i)
                            strParameters &= String.Concat("@", arrColumns(i))
                        End If
                    Next

                    Dim strWriteQuery As String = String.Concat("INSERT INTO PSWebEnrolment_HCFECustomForms.dbo.LICForm (", strColumns, ") VALUES (", strParameters, ");")

                    Using SQLConn As New SqlConnection(ConfigurationManager.ConnectionStrings("LocalSqlServer_HCFECustomForms").ConnectionString)
                        Using SQLInsertComm As New SqlCommand()
                            With SQLInsertComm
                                .Connection = SQLConn
                                .CommandType = Data.CommandType.Text
                                .CommandText = strWriteQuery

                            End With

                            Try
                                SQLConn.Open()

                                ' Loop through the column array, add the SQL parameters with the value
                                For i As Integer = 0 To arrColumns.Count - 1
                                    Dim paramname As String = String.Concat("@", arrColumns(i))
                                    'SQLInsertComm.Parameters(paramname).Value = IIf(lstData(i) Is Nothing, DBNull.Value, lstData(i))
                                    SQLInsertComm.Parameters.AddWithValue(paramname, IIf(IsBlank(lstData(i)), DBNull.Value, lstData(i)))
                                    If lstData(i).GetType() = GetType(Byte()) Then
                                        SQLInsertComm.Parameters(paramname).SqlDbType = SqlDbType.VarBinary
                                        SQLInsertComm.Parameters(paramname).Size = -1
                                    End If
                                Next
                                SQLInsertComm.ExecuteNonQuery()
                            Catch ex As Exception
                                Throw New CCCTechnicalException(ex.Message.ToString())
                            End Try
                        End Using

                    End Using


                End Sub

            End Class


            ''' <summary>
            ''' LEGACY FUNCTION - Writes LIC data to database. Replaced with the OOP method via the LICData class.
            ''' </summary>
            Public Shared Sub WriteLICData(ByVal dtTimeOfSubmission As DateTime, ByVal strAcademicYearID As String, ByVal strFirstForename As String, ByVal strSurname As String,
                                       ByVal strRefNo As String, ByVal byteStudentSignature As Byte(), ByVal dtDateOfBirth As DateTime,
                                       ByVal bIsRegisteredDisabled As Boolean, ByVal bHasEHCPlan As Boolean, ByVal strDisabilityCategories As String,
                                       ByVal bHasEpiPen As Boolean, ByVal bReceivingMedicalAttentionMedication As Boolean,
                                       ByVal bIsPregnant As Boolean, ByVal strOtherMedicalInfo As String, ByVal bConsentToContactPG18Plus As Boolean, ByVal intNoOfEmergencyContacts As Integer,
                                       ByVal intContact1TypeID As Integer, ByVal strContact1FirstName As String, ByVal strContact1Surname As String,
                                       ByVal strContact1AddressLine1 As String, ByVal strContact1AddressLine2 As String, ByVal strContact1AddressLine3 As String, ByVal strContact1AddressLine4 As String,
                                       ByVal strContact1PostcodeOut As String, ByVal strContact1PostcodeIn As String,
                                       ByVal strContact1Tel As String, ByVal strContact1MobileTel As String, ByVal strContact1Email As String, ByVal intContact1RelationshipID As Integer,
                                       ByVal bContact1IsLivingWithContact As Boolean, ByVal bContact1AgreeToPGSMS As Boolean, byteContact1Signature As Byte(),
                                       ByVal intContact2TypeID As Integer, ByVal strContact2FirstName As String, ByVal strContact2Surname As String,
                                       ByVal strContact2AddressLine1 As String, ByVal strContact2AddressLine2 As String, ByVal strContact2AddressLine3 As String, ByVal strContact2AddressLine4 As String,
                                       ByVal strContact2PostcodeOut As String, ByVal strContact2PostcodeIn As String,
                                       ByVal strContact2Tel As String, ByVal strContact2MobileTel As String, ByVal strContact2Email As String, ByVal intContact2RelationshipID As Integer,
                                       ByVal bContact2IsLivingWithContact As Boolean, ByVal bContact2AgreeToPGSMS As Boolean, byteContact2Signature As Byte())

                'Write text fields first, then upload the files
                Dim strWriteQuery As String = String.Empty

                strWriteQuery = "INSERT INTO PSWebEnrolment_HCFECustomForms.dbo.LICForm "
                strWriteQuery &= "(AcademicYearID, FirstForename, Surname, RefNo, StudentSignature, DateOfBirth, DateFormCompleted, "
                strWriteQuery &= "IsRegisteredDisabled, HasEHCPlan, DisabilityCategories, HasEpiPen, ReceivingMedicalAttentionMedication, "
                strWriteQuery &= "IsPregnant, OtherMedicalInfo, ConsentToContactPG18Plus, NoOfEmergencyContacts, "
                strWriteQuery &= "Contact1TypeID, Contact1FirstName, Contact1Surname, "
                strWriteQuery &= "Contact1AddressLine1, Contact1AddressLine2, Contact1AddressLine3, Contact1AddressLine4, Contact1PostcodeOut, Contact1PostcodeIn, "
                strWriteQuery &= "Contact1Tel, Contact1MobileTel, Contact1Email, Contact1RelationshipID, Contact1IsLivingWithContact, Contact1AgreeToPGSMS, Contact1Signature"
                If intNoOfEmergencyContacts = 2 Then
                    strWriteQuery &= ", Contact2TypeID, Contact2FirstName, Contact2Surname, "
                    strWriteQuery &= "Contact2AddressLine1, Contact2AddressLine2, Contact2AddressLine3, Contact2AddressLine4, Contact2PostcodeOut, Contact2PostcodeIn, "
                    strWriteQuery &= "Contact2Tel, Contact2MobileTel, Contact2Email, Contact2RelationshipID, Contact2IsLivingWithContact, Contact2AgreeToPGSMS, Contact2Signature"
                    strWriteQuery &= ") "
                Else
                    strWriteQuery &= ") "
                End If

                ' Parameters
                strWriteQuery &= "VALUES (@AcademicYearID, @FirstForename, @Surname, @RefNo, @StudentSignature, @DateOfBirth, @DateFormCompleted, "
                strWriteQuery &= "@IsRegisteredDisabled, @HasEHCPlan, @DisabilityCategories, @HasEpiPen, @ReceivingMedicalAttentionMedication,"
                strWriteQuery &= "@IsPregnant, @OtherMedicalInfo, @ConsentToContactPG18Plus, @NoOfEmergencyContacts, "
                strWriteQuery &= "@Contact1TypeID, @Contact1FirstName, @Contact1Surname, "
                strWriteQuery &= "@Contact1AddressLine1, @Contact1AddressLine2, @Contact1AddressLine3, @Contact1AddressLine4, @Contact1PostcodeOut, @Contact1PostcodeIn, "
                strWriteQuery &= "@Contact1Tel, @Contact1MobileTel, @Contact1Email, @Contact1RelationshipID, @Contact1IsLivingWithContact, @Contact1AgreeToPGSMS, @Contact1Signature"
                If intNoOfEmergencyContacts = 2 Then
                    strWriteQuery &= ", @Contact2TypeID, @Contact2FirstName, @Contact2Surname, "
                    strWriteQuery &= "@Contact2AddressLine1, @Contact2AddressLine2, @Contact2AddressLine3, @Contact2AddressLine4, @Contact2PostcodeOut, @Contact2PostcodeIn, "
                    strWriteQuery &= "@Contact2Tel, @Contact2MobileTel, @Contact2Email, @Contact2RelationshipID, @Contact2IsLivingWithContact, @Contact2AgreeToPGSMS, @Contact2Signature"
                    strWriteQuery &= ") "
                Else
                    strWriteQuery &= ") "
                End If

                Using SQLConn As New SqlConnection(ConfigurationManager.ConnectionStrings("LocalSqlServer_HCFECustomForms").ConnectionString)
                    Using SQLInsertComm As New SqlCommand()
                        With SQLInsertComm
                            .Connection = SQLConn
                            .CommandType = Data.CommandType.Text
                            .CommandText = strWriteQuery
                            .Parameters.Add("@AcademicYearID", SqlDbType.Char, 5).Value = strAcademicYearID
                            .Parameters.Add("@FirstForename", SqlDbType.NVarChar, 40).Value = strFirstForename
                            .Parameters.Add("@Surname", SqlDbType.NVarChar, 30).Value = strSurname
                            .Parameters.Add("@RefNo", SqlDbType.Char, 12).Value = IIf(String.IsNullOrEmpty(strRefNo), DBNull.Value, strRefNo)
                            .Parameters.Add("@StudentSignature", SqlDbType.VarBinary).Value = byteStudentSignature
                            .Parameters.Add("@DateOfBirth", SqlDbType.SmallDateTime).Value = dtDateOfBirth
                            .Parameters.Add("@IsRegisteredDisabled", SqlDbType.Bit).Value = bIsRegisteredDisabled
                            .Parameters.Add("@HasEHCPlan", SqlDbType.Bit).Value = bHasEHCPlan
                            .Parameters.Add("@DisabilityCategories", SqlDbType.NVarChar, 255).Value = IIf(String.IsNullOrEmpty(strDisabilityCategories), DBNull.Value, strDisabilityCategories)
                            .Parameters.Add("@HasEpiPen", SqlDbType.Bit).Value = bHasEpiPen
                            .Parameters.Add("@ReceivingMedicalAttentionMedication", SqlDbType.Bit).Value = bReceivingMedicalAttentionMedication
                            .Parameters.Add("@IsPregnant", SqlDbType.Bit).Value = bIsPregnant
                            .Parameters.Add("@OtherMedicalInfo", SqlDbType.VarChar).Value = IIf(String.IsNullOrEmpty(strOtherMedicalInfo), DBNull.Value, strOtherMedicalInfo)
                            .Parameters.Add("@ConsentToContactPG18Plus", SqlDbType.Bit).Value = bConsentToContactPG18Plus
                            .Parameters.Add("@DateFormCompleted", SqlDbType.DateTime).Value = dtTimeOfSubmission

                            .Parameters.Add("@NoOfEmergencyContacts", SqlDbType.Int).Value = intNoOfEmergencyContacts

                            .Parameters.Add("@Contact1TypeID", SqlDbType.Int).Value = IIf(intContact1TypeID > 0, intContact1TypeID, DBNull.Value)
                            .Parameters.Add("@Contact1FirstName", SqlDbType.VarChar, 20).Value = IIf(String.IsNullOrEmpty(strContact1FirstName), DBNull.Value, strContact1FirstName)
                            .Parameters.Add("@Contact1Surname", SqlDbType.VarChar, 50).Value = IIf(String.IsNullOrEmpty(strContact1Surname), DBNull.Value, strContact1Surname)
                            .Parameters.Add("@Contact1AddressLine1", SqlDbType.VarChar, 100).Value = IIf(String.IsNullOrEmpty(strContact1AddressLine1), DBNull.Value, strContact1AddressLine1)
                            .Parameters.Add("@Contact1AddressLine2", SqlDbType.VarChar, 100).Value = IIf(String.IsNullOrEmpty(strContact1AddressLine2), DBNull.Value, strContact1AddressLine2)
                            .Parameters.Add("@Contact1AddressLine3", SqlDbType.VarChar, 100).Value = IIf(String.IsNullOrEmpty(strContact1AddressLine3), DBNull.Value, strContact1AddressLine3)
                            .Parameters.Add("@Contact1AddressLine4", SqlDbType.VarChar, 100).Value = IIf(String.IsNullOrEmpty(strContact1AddressLine4), DBNull.Value, strContact1AddressLine4)
                            .Parameters.Add("@Contact1PostcodeOut", SqlDbType.VarChar, 4).Value = IIf(String.IsNullOrEmpty(strContact1PostcodeOut), DBNull.Value, strContact1PostcodeOut)
                            .Parameters.Add("@Contact1PostcodeIn", SqlDbType.VarChar, 3).Value = IIf(String.IsNullOrEmpty(strContact1PostcodeIn), DBNull.Value, strContact1PostcodeIn)
                            .Parameters.Add("@Contact1Tel", SqlDbType.VarChar, 35).Value = IIf(String.IsNullOrEmpty(strContact1Tel), DBNull.Value, strContact1Tel)
                            .Parameters.Add("@Contact1MobileTel", SqlDbType.VarChar, 35).Value = IIf(String.IsNullOrEmpty(strContact1MobileTel), DBNull.Value, strContact1MobileTel)
                            .Parameters.Add("@Contact1Email", SqlDbType.VarChar, 250).Value = IIf(String.IsNullOrEmpty(strContact1Email), DBNull.Value, strContact1Email)
                            .Parameters.Add("@Contact1RelationshipID", SqlDbType.Int).Value = IIf(intContact1RelationshipID > 0, intContact1RelationshipID, DBNull.Value)
                            .Parameters.Add("@Contact1IsLivingWithContact", SqlDbType.Bit).Value = bContact1IsLivingWithContact
                            .Parameters.Add("@Contact1AgreeToPGSMS", SqlDbType.Bit).Value = IIf(bContact1AgreeToPGSMS, True, DBNull.Value)
                            .Parameters.Add("@Contact1Signature", SqlDbType.VarBinary).Value = IIf(byteContact1Signature IsNot Nothing, byteContact1Signature, DBNull.Value)

                            If intNoOfEmergencyContacts = 2 Then
                                .Parameters.Add("@Contact2TypeID", SqlDbType.Int).Value = IIf(intContact2TypeID > 0, intContact2TypeID, DBNull.Value)
                                .Parameters.Add("@Contact2FirstName", SqlDbType.VarChar, 20).Value = IIf(String.IsNullOrEmpty(strContact2FirstName), DBNull.Value, strContact2FirstName)
                                .Parameters.Add("@Contact2Surname", SqlDbType.VarChar, 50).Value = IIf(String.IsNullOrEmpty(strContact2Surname), DBNull.Value, strContact2Surname)
                                .Parameters.Add("@Contact2AddressLine1", SqlDbType.VarChar, 100).Value = IIf(String.IsNullOrEmpty(strContact2AddressLine1), DBNull.Value, strContact2AddressLine1)
                                .Parameters.Add("@Contact2AddressLine2", SqlDbType.VarChar, 100).Value = IIf(String.IsNullOrEmpty(strContact2AddressLine2), DBNull.Value, strContact2AddressLine2)
                                .Parameters.Add("@Contact2AddressLine3", SqlDbType.VarChar, 100).Value = IIf(String.IsNullOrEmpty(strContact2AddressLine3), DBNull.Value, strContact2AddressLine3)
                                .Parameters.Add("@Contact2AddressLine4", SqlDbType.VarChar, 100).Value = IIf(String.IsNullOrEmpty(strContact2AddressLine4), DBNull.Value, strContact2AddressLine4)
                                .Parameters.Add("@Contact2PostcodeOut", SqlDbType.VarChar, 4).Value = IIf(String.IsNullOrEmpty(strContact2PostcodeOut), DBNull.Value, strContact2PostcodeOut)
                                .Parameters.Add("@Contact2PostcodeIn", SqlDbType.VarChar, 3).Value = IIf(String.IsNullOrEmpty(strContact2PostcodeIn), DBNull.Value, strContact2PostcodeIn)
                                .Parameters.Add("@Contact2Tel", SqlDbType.VarChar, 35).Value = IIf(String.IsNullOrEmpty(strContact2Tel), DBNull.Value, strContact2Tel)
                                .Parameters.Add("@Contact2MobileTel", SqlDbType.VarChar, 35).Value = IIf(String.IsNullOrEmpty(strContact2MobileTel), DBNull.Value, strContact2MobileTel)
                                .Parameters.Add("@Contact2Email", SqlDbType.VarChar, 250).Value = IIf(String.IsNullOrEmpty(strContact2Email), DBNull.Value, strContact2Email)
                                .Parameters.Add("@Contact2RelationshipID", SqlDbType.Int).Value = IIf(intContact2RelationshipID > 0, intContact2RelationshipID, DBNull.Value)
                                .Parameters.Add("@Contact2IsLivingWithContact", SqlDbType.Bit).Value = bContact2IsLivingWithContact
                                .Parameters.Add("@Contact2AgreeToPGSMS", SqlDbType.Bit).Value = IIf(bContact2AgreeToPGSMS, True, DBNull.Value)
                                .Parameters.Add("@Contact2Signature", SqlDbType.VarBinary).Value = IIf(byteContact2Signature IsNot Nothing, byteContact2Signature, DBNull.Value)
                            End If

                        End With

                        Try
                            SQLConn.Open()
                            SQLInsertComm.ExecuteNonQuery()
                        Catch ex As Exception
                            Throw New CCCTechnicalException(ex.Message.ToString())
                        End Try
                    End Using

                End Using
            End Sub


        End Class

    End Class

End Namespace