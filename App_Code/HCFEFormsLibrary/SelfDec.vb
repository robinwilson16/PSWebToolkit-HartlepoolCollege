Imports System.Data
Imports System.Data.SqlClient
Imports System.IO
Imports CompassCC.CCCSystem.CCCCommon
Imports HartlepoolCollege.HCFEPSWebEnrolmentLibrary
Imports HartlepoolCollege.HCFEFormsLibrary
Imports Microsoft.VisualBasic
Imports System.Linq
Imports System.Collections.Generic

Namespace HartlepoolCollege
    Partial Public Class HCFEFormsLibrary

        Public Class SelfDec

            Public Class SelfDecData
                Inherits BaseFormData

                Property DateFormCompleted As DateTime
                Property AcademicYearID As String
                Property FirstForename As String
                Property Surname As String
                Property OtherForenames As String
                Property RefNo As String
                Property StudentSignature As Byte()
                Property DateOfBirth As DateTime
                Property BenefitTypeID As Integer
                Property OtherBenefitIncSupp As Boolean?
                Property OtherBenefitCounTax As Boolean?
                Property OtherBenefitWorkCred As Boolean?
                Property OtherBenefitState As Boolean?
                Property OtherBenefitStateText As String
                Property x_SelfDecID As Integer ' Marked with x_ to exclude from SQL Writing

                Public Sub SaveResponse()
                    WriteToDB()
                End Sub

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

                    Dim strWriteQuery As String = String.Concat("INSERT INTO PSWebEnrolment_HCFECustomForms.dbo.SelfDecForm (", strColumns, ") VALUES (", strParameters, ");")

                    Using SQLConn As New SqlConnection(ConfigurationManager.ConnectionStrings("LocalSqlServer_HCFECustomForms").ConnectionString)
                        Using SQLInsertComm As New SqlCommand()
                            With SQLInsertComm
                                .Connection = SQLConn
                                .CommandType = Data.CommandType.Text
                                .CommandText = strWriteQuery

                            End With

                            Try
                                SQLConn.Open()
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

                                ' Get newly inserted ID for FileUpload
                                SQLInsertComm.CommandText = "SELECT @@IDENTITY"
                                x_SelfDecID = SQLInsertComm.ExecuteScalar()
                            Catch ex As Exception
                                Throw New CCCTechnicalException(ex.Message.ToString())
                            End Try
                        End Using

                    End Using

                End Sub

            End Class

            ''' <summary>
            ''' Writes Self-Declaration data to database
            ''' </summary>
            Public Shared Sub WriteSelfDecData(ByVal dtTimeOfSubmission As DateTime, ByVal dtDateOfBirth As DateTime, ByVal strFirstName As String, ByVal strSurname As String,
                                           ByVal strOtherForenames As String, ByVal strRefNo As String, ByVal byteSignature As Byte(), ByVal intBenefitType As String,
                                           ByVal bOtherBenefitIncSupp As Boolean, ByVal bOtherBenefitCounTax As Boolean, ByVal bOtherBenefitWorkCred As Boolean,
                                           ByVal bOtherBenefitState As Boolean, ByVal strOtherBenefitStateText As String, ByVal strAcademicYearID As String)

                'Write text fields first, then upload the files
                Dim strWriteQuery As String = String.Empty

                strWriteQuery = "INSERT INTO PSWebEnrolment_HCFECustomForms.dbo.SelfDecForm "
                strWriteQuery &= "(FirstForename, Surname, OtherForenames, RefNo, StudentSignature, DateOfBirth, "
                strWriteQuery &= "BenefitTypeID, OtherBenefitIncSupp, OtherBenefitCounTax, OtherBenefitWorkCred, OtherBenefitState, OtherBenefitStateText, DateFormCompleted, AcademicYearID) "

                strWriteQuery &= "VALUES (@FirstForename, @Surname, @OtherForenames, @RefNo, @StudentSignature, @DateOfBirth, "
                strWriteQuery &= "@BenefitTypeID, @OtherBenefitIncSupp, @OtherBenefitCounTax, @OtherBenefitWorkCred, @OtherBenefitState, @OtherBenefitStateText, @DateFormCompleted, @AcademicYearID)"

                Using SQLConn As New SqlConnection(ConfigurationManager.ConnectionStrings("LocalSqlServer_HCFECustomForms").ConnectionString)
                    Using SQLInsertComm As New SqlCommand()
                        With SQLInsertComm
                            .Connection = SQLConn
                            .CommandType = Data.CommandType.Text
                            .CommandText = strWriteQuery
                            .Parameters.Add("@FirstForename", SqlDbType.NVarChar, 40).Value = strFirstName
                            .Parameters.Add("@Surname", SqlDbType.NVarChar, 30).Value = strSurname
                            .Parameters.Add("@OtherForenames", SqlDbType.NVarChar, 30).Value = IIf(Len(strOtherForenames) = 0, DBNull.Value, strOtherForenames)
                            .Parameters.Add("@RefNo", SqlDbType.Char, 12).Value = IIf(Len(FormatStudentNumber(strRefNo)) = 0, DBNull.Value, FormatStudentNumber(strRefNo))
                            .Parameters.Add("@StudentSignature", SqlDbType.VarBinary).Value = byteSignature
                            .Parameters.Add("@DateOfBirth", SqlDbType.SmallDateTime).Value = dtDateOfBirth
                            .Parameters.Add("@BenefitTypeID", SqlDbType.Int).Value = intBenefitType
                            .Parameters.Add("@OtherBenefitIncSupp", SqlDbType.Bit).Value = IIf(bOtherBenefitIncSupp, True, DBNull.Value)
                            .Parameters.Add("@OtherBenefitCounTax", SqlDbType.Bit).Value = IIf(bOtherBenefitCounTax, True, DBNull.Value)
                            .Parameters.Add("@OtherBenefitWorkCred", SqlDbType.Bit).Value = IIf(bOtherBenefitWorkCred, True, DBNull.Value)
                            .Parameters.Add("@OtherBenefitState", SqlDbType.Bit).Value = IIf(bOtherBenefitState, True, DBNull.Value)
                            .Parameters.Add("@OtherBenefitStateText", SqlDbType.NVarChar, 70).Value = IIf(String.IsNullOrEmpty(strOtherBenefitStateText), DBNull.Value, strOtherBenefitStateText)
                            .Parameters.Add("@DateFormCompleted", SqlDbType.DateTime).Value = dtTimeOfSubmission
                            .Parameters.Add("@AcademicYearID", SqlDbType.Char, 5).Value = strAcademicYearID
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

            ''' <summary>
            ''' Writes uploaded self-dec evidence to Database by converting files to Byte()
            ''' </summary>
            ''' <param name="intSelfDecID">Self-Declaration Database Identifier</param>
            ''' <param name="hfc">Input HttpFileCollection to convert to Byte array</param>
            Public Shared Sub WriteSelfDecEvidenceUpload(ByVal intSelfDecID As Integer, ByVal hfc As HttpFileCollection)

                'Insert data query
                Dim strWriteQuery As String = String.Empty
                strWriteQuery = "INSERT INTO PSWebEnrolment_HCFECustomForms.dbo.SelfDecForm_EvidenceFiles "
                strWriteQuery &= "(SelfDecID, [File], FileSize, OriginalFileName, FileUploadDateTime) "
                strWriteQuery &= "VALUES (@SelfDecID, @File, @FileSize, @OriginalFileName, @FileUploadDateTime)"
                '

                Dim iUploadedCnt As Integer = 0
                Dim iFailedCnt As Integer = 0

                For i As Integer = 0 To hfc.Count - 1
                    Dim hpf As HttpPostedFile = hfc(i)

                    Using fs As Stream = hfc(i).InputStream
                        Using br As New BinaryReader(fs)
                            Dim bytes As Byte() = br.ReadBytes(CInt(fs.Length))

                            Using SQLConn As New SqlConnection(ConfigurationManager.ConnectionStrings("LocalSqlServer_HCFECustomForms").ConnectionString)
                                Using SQLInsertComm As New SqlCommand()
                                    With SQLInsertComm
                                        .Connection = SQLConn
                                        .CommandType = Data.CommandType.Text
                                        .CommandText = strWriteQuery
                                        .Parameters.Add("@SelfDecID", SqlDbType.Int).Value = intSelfDecID
                                        .Parameters.Add("@File", SqlDbType.Binary).Value = bytes
                                        .Parameters.Add("@FileSize", SqlDbType.BigInt).Value = hpf.ContentLength
                                        .Parameters.Add("@OriginalFileName", SqlDbType.VarChar, 255).Value = hfc(i).FileName
                                        .Parameters.Add("@FileUploadDateTime", SqlDbType.DateTime).Value = DateTime.Now()
                                    End With

                                    Try
                                        SQLConn.Open()
                                        SQLInsertComm.ExecuteNonQuery()
                                    Catch ex As Exception
                                        Throw New CCCTechnicalException(ex.Message.ToString())
                                    End Try
                                End Using
                            End Using
                        End Using
                    End Using
                Next

            End Sub

            ''' <summary>
            ''' Returns self-dec table ID of newly submitted forms, to use in uploading evidence
            ''' </summary>
            ''' <param name="dtTimeOfSubmission">Datetime of Self-Dec form submission</param>
            ''' <param name="strSurname">Submitters Surname</param>
            ''' <param name="strFirstName">Submitters Firstname</param>
            ''' <returns></returns>
            Public Shared Function GetNewlyCreatedSelfDecID(ByVal dtTimeOfSubmission As DateTime, ByVal strSurname As String, ByVal strFirstName As String) As Integer

                Dim intCreatedSelfDecID As Integer

                'Select matching form ID from database
                Dim strSelectQuery As String = String.Empty
                strSelectQuery = "SELECT SelfDecID FROM PSWebEnrolment_HCFECustomForms.dbo.SelfDecForm "
                strSelectQuery &= "WHERE DateFormCompleted = @DateFormCompleted AND Surname = @Surname AND FirstForename = @FirstForename"
                '

                Using SQLConn As New SqlConnection(ConfigurationManager.ConnectionStrings("LocalSqlServer_HCFECustomForms").ConnectionString)

                    Using SQLSelectComm As New SqlCommand()
                        With SQLSelectComm
                            .Connection = SQLConn
                            .CommandType = Data.CommandType.Text
                            .CommandText = strSelectQuery
                            .Parameters.Add("@DateFormCompleted", SqlDbType.DateTime).Value = dtTimeOfSubmission
                            .Parameters.Add("@Surname", SqlDbType.NVarChar, 30).Value = strSurname
                            .Parameters.Add("@FirstForename", SqlDbType.NVarChar, 30).Value = strFirstName
                        End With

                        Try
                            SQLConn.Open()
                            intCreatedSelfDecID = CInt(SQLSelectComm.ExecuteScalar())
                        Catch ex As Exception
                            Throw New CCCTechnicalException(ex.Message.ToString())
                        End Try
                    End Using
                End Using

                Return intCreatedSelfDecID

            End Function

        End Class

    End Class

End Namespace