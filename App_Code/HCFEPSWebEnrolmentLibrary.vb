Imports Microsoft.VisualBasic
Imports CompassCC.CCCSystem.CCCCommon
Imports CompassCC.ProSolution.PSWebEnrolmentKit
Imports Microsoft.VisualBasic.CompilerServices

Namespace HartlepoolCollege

    ''' <summary>
    ''' HCFEPSWebEnrolmentLibrary - Contains various functions/subs for additional features, validation etc.
    ''' </summary>
    Public Class HCFEPSWebEnrolmentLibrary

        '' Offering/Academic Year Functions

        ''' <summary>
        ''' DEPRECATED - Returns student age on 31st of august of the academic year, using the Academic Year of Offering 0 in basket
        ''' </summary>
        ''' <param name="BirthDate">Student's Date of Birth</param>
        ''' <returns></returns>
        Public Shared Function GetAgeOn31AugFromBasketOffering(BirthDate As DateTime) As Integer

            If WorkingData.ShoppingCart.Items IsNot Nothing Then

                Dim strOfferingAcYr As String = GetOfferingAcademicYearID(WorkingData.ShoppingCart.Items(0).OfferingID)

                Dim tblAcYr As New AcademicYearDataTable()
                Dim vAcYr As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblAcYr)

                vAcYr.Columns.AddAllColumns(True, False)
                vAcYr.Filters.SetColumnFilter(tblAcYr.AcademicYearIDColumn, strOfferingAcYr, FilterOperator.OperatorEquals)

                tblAcYr.TableAdapter.Load(tblAcYr, vAcYr)

                Dim OfferingAcYr31Aug As DateTime = DateTime.Parse("31/08/" & tblAcYr.Rows(0)("Number").ToString)
                Dim num As Integer = OfferingAcYr31Aug.Year - BirthDate.Year
                If OfferingAcYr31Aug.Month < BirthDate.Month Or (OfferingAcYr31Aug.Month = BirthDate.Month And OfferingAcYr31Aug.Day < BirthDate.Day) Then
                    num -= 1
                End If
                Return num
            Else
                Return 0
            End If
        End Function

        ''' <summary>
        ''' DEPRECATED - Gets the start date of the Academic Year, using the Academic Year of Offering 0 in basket
        ''' </summary>
        ''' <returns></returns>
        Public Shared Function GetStartDateOfAcademicYearFromBasketOffering() As DateTime

            If WorkingData.ShoppingCart IsNot Nothing Then

                Dim strOfferingAcYrID As String = GetOfferingAcademicYearID(WorkingData.ShoppingCart.Items(0).OfferingID)

                Dim tblAcYr As New AcademicYearDataTable
                Dim vAcYr As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblAcYr)

                vAcYr.Columns.AddAllColumns(True, False)
                vAcYr.Filters.SetColumnFilter(tblAcYr.AcademicYearIDColumn, strOfferingAcYrID, FilterOperator.OperatorEquals)

                tblAcYr.TableAdapter.Load(tblAcYr, vAcYr)

                Return tblAcYr.Rows(0)("StartDate")
            Else
                Return Nothing
            End If

        End Function

        ''' <summary>
        ''' Calcualtes & returns student age on 31st of august of specified academic year
        ''' </summary>
        ''' <param name="BirthDate">Student's date of birth</param>
        ''' <param name="AcYrNum">Academic Year number from ProSolution database (start year of AcYr)</param>
        ''' <returns></returns>
        Public Shared Function GetAgeOn31AugFromAcademicYear(ByVal BirthDate As DateTime, ByVal AcYrNum As String) As Integer

            Dim OfferingAcYr31Aug As DateTime = DateTime.Parse("31/08/" & AcYrNum)
            Dim num As Integer = OfferingAcYr31Aug.Year - BirthDate.Year
            If OfferingAcYr31Aug.Month < BirthDate.Month Or (OfferingAcYr31Aug.Month = BirthDate.Month And OfferingAcYr31Aug.Day < BirthDate.Day) Then
                num -= 1
            End If
            Return num

        End Function

        ''' <summary>
        ''' DEPRECATED - Returns the Academic Year ID of the specified Offering
        ''' </summary>
        ''' <param name="intOfferingID">ProSolution OfferingID</param>
        ''' <returns>AcademicYearID e.g. "19/20" or "20/21"</returns>
        Public Shared Function GetOfferingAcademicYearID(ByVal intOfferingID As Integer) As String

            Dim tblOffering As New OfferingDataTable
            Dim vOffering As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblOffering)

            vOffering.Filters.SetColumnFilter(tblOffering.OfferingIDColumn, intOfferingID, FilterOperator.OperatorEquals)
            vOffering.Columns.AddPKColumns()
            vOffering.Columns.EnsureColumnIsSelected(True, False, tblOffering.AcademicYearIDColumn)

            tblOffering.TableAdapter.Load(tblOffering, vOffering)

            Return tblOffering.Rows(0)("AcademicYearID").ToString

        End Function

        ''' <summary>
        ''' DEPRECATED - Returns the Offering Type ID from the specified Offering
        ''' </summary>
        ''' <param name="intOfferingID">ProSolution OfferingID</param>
        ''' <returns>OfferingTypeID e.g. 1</returns>
        Public Shared Function GetOfferingTypeID(ByVal intOfferingID As Integer) As String

            Dim tblOffering As New OfferingDataTable
            Dim vOffering As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblOffering)

            vOffering.Filters.SetColumnFilter(tblOffering.OfferingIDColumn, intOfferingID, FilterOperator.OperatorEquals)
            vOffering.Columns.AddPKColumns()
            vOffering.Columns.EnsureColumnIsSelected(True, False, tblOffering.OfferingTypeIDColumn)

            tblOffering.TableAdapter.Load(tblOffering, vOffering)

            Return tblOffering.Rows(0)("OfferingTypeID").ToString

        End Function

        ''' <summary>
        ''' DEPRECATED - Returns Course Code of the specified Offering
        ''' </summary>
        ''' <param name="intOfferingID">ProSolution OfferingID</param>
        ''' <returns>Code e.g. T3228F-9FY1A</returns>
        Public Shared Function GetOfferingCode(ByVal intOfferingID As Integer) As String

            Dim tblOffering As New OfferingDataTable
            Dim vOffering As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblOffering)

            vOffering.Filters.SetColumnFilter(tblOffering.OfferingIDColumn, intOfferingID, FilterOperator.OperatorEquals)
            vOffering.Columns.AddPKColumns()
            vOffering.Columns.EnsureColumnIsSelected(True, False, tblOffering.CodeColumn)

            tblOffering.TableAdapter.Load(tblOffering, vOffering)

            Return tblOffering.Rows(0)("Code").ToString

        End Function

        ''' <summary>
        ''' DEPRECATED - Returns the academic year (without /) for page versioning, using Offering 0 in basket.
        ''' </summary>
        ''' <returns>e.g. 2021</returns>
        Public Shared Function GetPageVersionAcYrFromBasketOffering() As String

            Dim HasEnrolments As Boolean = WorkingData.ShoppingCart IsNot Nothing AndAlso WorkingData.ShoppingCart.ContainsItemsOfType("Enrolment")

            If HasEnrolments Then
                Dim tblOffering As New OfferingDataTable
                Dim vOffering As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblOffering)

                vOffering.Filters.SetColumnFilter(tblOffering.OfferingIDColumn, WorkingData.ShoppingCart.Items(0).OfferingID, FilterOperator.OperatorEquals)
                vOffering.Columns.AddPKColumns()
                vOffering.Columns.EnsureColumnIsSelected(True, False, tblOffering.AcademicYearIDColumn)

                tblOffering.TableAdapter.Load(tblOffering, vOffering)

                Dim strAcYrNoSlash As String = Replace(tblOffering.Rows(0)("AcademicYearID").ToString, "/", "")

                Select Case strAcYrNoSlash
                    Case 1920
                        Return ""
                    Case Else
                        Return strAcYrNoSlash
                End Select

            Else
                Return ""
            End If

        End Function

        ''' <summary>
        ''' DEPRECATED - Returns start date of the specified offering
        ''' </summary>
        ''' <param name="intOfferingID">ProSolution OfferingID</param>
        ''' <returns>Start Date e.g. 01/08/2020</returns>
        Public Shared Function GetOfferingStartDate(intOfferingID As Integer) As Date

            Dim tblOffering As New OfferingDataTable
            Dim vOffering As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblOffering)

            vOffering.Columns.AddPKColumns()
            vOffering.Columns.EnsureColumnIsSelected(True, False, tblOffering.StartDateColumn)
            vOffering.Filters.SetColumnFilter(tblOffering.OfferingIDColumn, intOfferingID, FilterOperator.OperatorEquals)

            tblOffering.TableAdapter.Load(tblOffering, vOffering)

            Return CDate(tblOffering.Rows(0)("StartDate"))

        End Function

        '' End Offering/AcYr Functions
        '------------------------------------------------------------------------

        '' String Functions

        Public Shared Function GetPageVersionAcYrID_NoSlash(ByVal strAcYrID As String) As String
            Dim strAcYrNoSlash As String = Replace(strAcYrID, "/", "")

            Select Case strAcYrNoSlash
                Case 1920
                    Return ""
                Case Else
                    Return strAcYrNoSlash
            End Select
        End Function

        Public Shared Function GetPostcodeOut(ByVal strPostCode As String) As String
            If Not String.IsNullOrEmpty(strPostCode) Then
                Dim strTrimmedPostCode As String = Replace(strPostCode, " ", "")
                Return strTrimmedPostCode.Substring(0, strTrimmedPostCode.Length - 3)
            Else
                Return ""
            End If
        End Function

        Public Shared Function GetPostcodeIn(ByVal strPostCode As String) As String
            If Not String.IsNullOrEmpty(strPostCode) Then
                Dim strTrimmedPostCode As String = Replace(strPostCode, " ", "")
                Return strTrimmedPostCode.Substring(GetPostcodeOut(strPostCode).Length, strTrimmedPostCode.Length - GetPostcodeOut(strPostCode).Length)
            Else
                Return ""
            End If
        End Function

        '' End String Functions
        '------------------------------------------------------------------------

        '' Get Data Table Functions

        Public Shared Function GetEthnicOriginDataTable() As EthnicGroupDataTable

            Dim tblEthnicGroup As New EthnicGroupDataTable
            Dim vEthnicGroup As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblEthnicGroup)

            vEthnicGroup.Columns.AddPKColumns()
            vEthnicGroup.Columns.EnsureColumnsAreSelected(True, False, tblEthnicGroup.EthnicGroupIDColumn, tblEthnicGroup.DescriptionColumn)

            vEthnicGroup.Filters.StartBracketBlock()
            vEthnicGroup.Filters.AddRow(LogicAndOr.And, tblEthnicGroup.EthnicGroupIDColumn, FilterOperator.OperatorNotEquals, 99, False)
            vEthnicGroup.Filters.EndBracketBlock()

            tblEthnicGroup.TableAdapter.Load(tblEthnicGroup, vEthnicGroup)

            Return tblEthnicGroup

        End Function

        Public Shared Function GetCountryDataTable() As CountryDataTable

            Dim tblCountry As New CountryDataTable
            Dim vCountry As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblCountry)

            vCountry.Columns.AddPKColumns()
            vCountry.Columns.EnsureColumnsAreSelected(True, False, tblCountry.CountryIDColumn, tblCountry.DescriptionColumn)

            vCountry.Filters.StartBracketBlock()
            vCountry.Filters.AddRow(LogicAndOr.And, tblCountry.CountryIDColumn, FilterOperator.OperatorNotEquals, "ZZ", False)
            vCountry.Filters.EndBracketBlock()

            tblCountry.TableAdapter.Load(tblCountry, vCountry)

            Return tblCountry

        End Function

        Public Shared Function GetNationalityDataTable() As HENationalityDataTable

            Dim tblNationality As New HENationalityDataTable
            Dim vNationality As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblNationality)

            vNationality.Columns.AddPKColumns()
            vNationality.Columns.EnsureColumnsAreSelected(True, False, tblNationality.NationalityIDColumn, tblNationality.DescriptionColumn)

            vNationality.Filters.StartBracketBlock()
            vNationality.Filters.AddRow(LogicAndOr.And, tblNationality.NationalityIDColumn, FilterOperator.OperatorNotEquals, "ZZ", False)
            vNationality.Filters.EndBracketBlock()

            tblNationality.TableAdapter.Load(tblNationality, vNationality)

            Return tblNationality

        End Function

        Public Shared Function GetLengthOfUnemploymentDataTable() As LengthOfUnemploymentDataTable

            Dim tblLengthOfUnemployment As New LengthOfUnemploymentDataTable
            Dim vLengthOfUnemployment As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblLengthOfUnemployment)

            vLengthOfUnemployment.Columns.AddPKColumns()
            vLengthOfUnemployment.Columns.EnsureColumnsAreSelected(True, False, tblLengthOfUnemployment.LengthOfUnemploymentIDColumn, tblLengthOfUnemployment.DescriptionColumn)

            vLengthOfUnemployment.Filters.StartBracketBlock()
            vLengthOfUnemployment.Filters.AddRow(LogicAndOr.And, tblLengthOfUnemployment.LengthOfUnemploymentIDColumn, FilterOperator.OperatorNotEquals, 98, False)
            vLengthOfUnemployment.Filters.AddRow(LogicAndOr.And, tblLengthOfUnemployment.LengthOfUnemploymentIDColumn, FilterOperator.OperatorNotEquals, 99, False)
            vLengthOfUnemployment.Filters.EndBracketBlock()

            tblLengthOfUnemployment.TableAdapter.Load(tblLengthOfUnemployment, vLengthOfUnemployment)

            Return tblLengthOfUnemployment

        End Function

        Public Shared Function GetLengthOfEmploymentDataTable() As LengthOfEmploymentDataTable

            Dim tblLengthOfEmployment As New LengthOfEmploymentDataTable
            Dim vLengthOfEmployment As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblLengthOfEmployment)

            vLengthOfEmployment.Columns.AddPKColumns()
            vLengthOfEmployment.Columns.EnsureColumnsAreSelected(True, False, tblLengthOfEmployment.LengthOfEmploymentIDColumn, tblLengthOfEmployment.DescriptionColumn)

            vLengthOfEmployment.Filters.StartBracketBlock()
            vLengthOfEmployment.Filters.AddRow(LogicAndOr.And, tblLengthOfEmployment.LengthOfEmploymentIDColumn, FilterOperator.OperatorNotEquals, 98, False)
            vLengthOfEmployment.Filters.AddRow(LogicAndOr.And, tblLengthOfEmployment.LengthOfEmploymentIDColumn, FilterOperator.OperatorNotEquals, 99, False)
            vLengthOfEmployment.Filters.EndBracketBlock()

            tblLengthOfEmployment.TableAdapter.Load(tblLengthOfEmployment, vLengthOfEmployment)

            Return tblLengthOfEmployment

        End Function

        Public Shared Function GetVerificationTypeDataTable() As VerificationTypeDataTable

            Dim tblVerificationType As New VerificationTypeDataTable
            Dim vVerificationType As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblVerificationType)

            vVerificationType.Columns.AddPKColumns()
            vVerificationType.Columns.EnsureColumnsAreSelected(True, False, tblVerificationType.VerificationTypeIDColumn, tblVerificationType.DescriptionColumn, tblVerificationType.EnabledColumn)

            vVerificationType.Filters.StartBracketBlock()
            vVerificationType.Filters.AddRow(LogicAndOr.And, tblVerificationType.EnabledColumn, FilterOperator.OperatorEquals, True, False)
            vVerificationType.Filters.AddRow(LogicAndOr.And, tblVerificationType.VerificationTypeIDColumn, FilterOperator.OperatorNotEquals, "0", False)
            vVerificationType.Filters.AddRow(LogicAndOr.And, tblVerificationType.VerificationTypeIDColumn, FilterOperator.OperatorNotEquals, "1", False)
            vVerificationType.Filters.EndBracketBlock()

            tblVerificationType.TableAdapter.Load(tblVerificationType, vVerificationType)

            Return tblVerificationType

        End Function

        Public Shared Function GetOfferingDataTable(ByVal OfferingID As Integer) As OfferingDataTable

            Dim tblOffering As New OfferingDataTable
            Dim vOffering As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblOffering)

            vOffering.Columns.AddPKColumns()
            vOffering.Columns.EnsureColumnsAreSelected(True, False, tblOffering.AcademicYearIDColumn,
                                                       tblOffering.StartDateColumn,
                                                       tblOffering.EndDateColumn,
                                                       tblOffering.OfferingTypeIDColumn
                                                       )

            vOffering.Filters.StartBracketBlock()
            vOffering.Filters.AddRow(LogicAndOr.And, tblOffering.OfferingIDColumn, FilterOperator.OperatorEquals, OfferingID, False)
            vOffering.Filters.EndBracketBlock()

            tblOffering.TableAdapter.Load(tblOffering, vOffering)


            Return tblOffering

        End Function

        Public Shared Function GetAcademicYearDataTable(ByVal strAcYrID As String) As AcademicYearDataTable
            Dim tblAcYr As New AcademicYearDataTable
            Dim vAcYr As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblAcYr)

            vAcYr.Columns.AddAllColumns(True, False)
            vAcYr.Filters.SetColumnFilter(tblAcYr.AcademicYearIDColumn, strAcYrID, FilterOperator.OperatorEquals)

            tblAcYr.TableAdapter.Load(tblAcYr, vAcYr)

            Return tblAcYr
        End Function

        Public Shared Function GetTitleDataTable() As TitleDataTable

            Dim tblTitle As New TitleDataTable
            Dim vTitle As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblTitle)

            vTitle.Columns.AddAllColumns()

            tblTitle.TableAdapter.Load(tblTitle, vTitle)

            Return tblTitle

        End Function

        Public Shared Function GetStudentContactRelationshipDataTable() As StudentContactRelationshipDataTable

            Dim tblStudentContactRelationship As New StudentContactRelationshipDataTable
            Dim vStudentContactRelationship As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblStudentContactRelationship)

            vStudentContactRelationship.Columns.AddAllColumns()

            vStudentContactRelationship.Filters.StartBracketBlock()
            vStudentContactRelationship.Filters.AddRow(LogicAndOr.And, tblStudentContactRelationship.StudentContactRelationshipIDColumn, FilterOperator.OperatorNotEquals, 29, False)
            vStudentContactRelationship.Filters.EndBracketBlock()

            tblStudentContactRelationship.TableAdapter.Load(tblStudentContactRelationship, vStudentContactRelationship)

            Return tblStudentContactRelationship

        End Function

        Public Shared Function GetDisabilityCategoriesDataTable() As DisabilityCategoryDataTable


            Dim tblDisabilityCategory As New DisabilityCategoryDataTable
            Dim vDisabilityCategory As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblDisabilityCategory)

            vDisabilityCategory.Columns.AddPKColumns()
            vDisabilityCategory.Columns.EnsureColumnsAreSelected(True, False, tblDisabilityCategory.DisabilityCategoryIDColumn, tblDisabilityCategory.DescriptionColumn, tblDisabilityCategory.EnabledColumn, tblDisabilityCategory.MinAcademicYearIDColumn, tblDisabilityCategory.MaxAcademicYearIDColumn)

            vDisabilityCategory.Filters.StartBracketBlock()
            vDisabilityCategory.Filters.AddRow(LogicAndOr.And, tblDisabilityCategory.EnabledColumn, FilterOperator.OperatorEquals, True, False)
            vDisabilityCategory.Filters.AddRow(LogicAndOr.And, tblDisabilityCategory.DisabilityCategoryIDColumn, FilterOperator.OperatorNotEquals, "99", False)
            vDisabilityCategory.Filters.EndBracketBlock()

            tblDisabilityCategory.TableAdapter.Load(tblDisabilityCategory, vDisabilityCategory)

            Return tblDisabilityCategory

        End Function


        '' End data table functions
        '------------------------------------------------------------------------

        ''' <summary>
        ''' Initialises the session variables used in the HCFESessionHandler class for use throughout the system.
        ''' </summary>
        ''' <param name="intOfferingID">OfferingID to load Offering/Academic Year data for</param>
        Public Shared Sub InitialiseSessionVariablesForEnrolment(intOfferingID As Integer)

            If HCFESessionHandler.Exists() Then
                HCFESessionHandler.OfferingDataTable = GetOfferingDataTable(intOfferingID)
                HCFESessionHandler.AcademicYearDataTable = GetAcademicYearDataTable(HCFESessionHandler.OfferingDataTable.Rows(0)("AcademicYearID").ToString)
                HCFESessionHandler.IsWBLOffering = IIf(HCFESessionHandler.OfferingDataTable.Rows(0)("OfferingTypeID").ToString = "7", True, False)
                HCFESessionHandler.IsHEOffering = IIf(HCFESessionHandler.OfferingDataTable.Rows(0)("OfferingTypeID").ToString = "10", True, False)
                HCFESessionHandler.AcademicYearID = HCFESessionHandler.OfferingDataTable.Rows(0)("AcademicYearID").ToString
                HCFESessionHandler.OfferingCode = HCFESessionHandler.OfferingDataTable.Rows(0)("Code").ToString()
            End If

        End Sub

        ''' <summary>
        ''' Helper function to determine if something is blank. Helpful for using DBNull.value
        ''' </summary>
        ''' <param name="obj">Input object</param>
        ''' <returns></returns>
        Public Shared Function IsBlank(obj As Object) As Boolean

            Select Case obj.GetType()
                Case GetType(String)
                    Return String.IsNullOrEmpty(obj.ToString())
                Case Else
                    Return obj Is Nothing
            End Select

        End Function


    End Class

End Namespace