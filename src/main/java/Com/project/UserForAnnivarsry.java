package Com.project;

public class UserForAnnivarsry {
    private String husbandName;
    private String wifeName;
    private String marriageDate;
    private String husbandNumber;
    private String wifeNumber;

    // Correct constructor to initialize variables
    public UserForAnnivarsry(String husbandName, String wifeName, String marriageDate, String husbandNumber, String wifeNumber) {
        this.husbandName = husbandName;
        this.wifeName = wifeName;
        this.marriageDate = marriageDate;
        this.husbandNumber = husbandNumber;
        this.wifeNumber = wifeNumber;
    }

    // Getter and Setter for husbandName
    public String getHusbandName() {
        return husbandName;
    }

    public void setHusbandName(String husbandName) {
        this.husbandName = husbandName;
    }

    // Getter and Setter for wifeName
    public String getWifeName() {
        return wifeName;
    }

    public void setWifeName(String wifeName) {
        this.wifeName = wifeName;
    }

    // Getter and Setter for marriageDate
    public String getMarriageDate() {
        return marriageDate;
    }

    public void setMarriageDate(String marriageDate) {
        this.marriageDate = marriageDate;
    }

    // Getter and Setter for husbandNumber
    public String getHusbandNumber() {
        return husbandNumber;
    }

    public void setHusbandNumber(String husbandNumber) {
        this.husbandNumber = husbandNumber;
    }

    // Getter and Setter for wifeNumber
    public String getWifeNumber() {
        return wifeNumber;
    }

    public void setWifeNumber(String wifeNumber) {
        this.wifeNumber = wifeNumber;
    }

    @Override
    public String toString() {
        return "UserForAnnivarsry{" +
                "husbandName='" + husbandName + '\'' +
                ", wifeName='" + wifeName + '\'' +
                ", marriageDate='" + marriageDate + '\'' +
                ", husbandNumber='" + husbandNumber + '\'' +
                ", wifeNumber='" + wifeNumber + '\'' +
                '}';
    }
}
