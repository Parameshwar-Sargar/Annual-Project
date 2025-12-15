package Com.project;

public class Anniversary {
    private String wifeName;
    private String husbandName;
    private String marriageDate;
    private String husbandPhone;
    private String wifePhone;
    private int isActive;  // ✅ Rename this to match JSP variable

    // ✅ Constructor
    public Anniversary(String wifeName, String husbandName, String marriageDate, String husbandPhone, String wifePhone, int isActive) {
        this.wifeName = wifeName;
        this.husbandName = husbandName;
        this.marriageDate = marriageDate;
        this.husbandPhone = husbandPhone;
        this.wifePhone = wifePhone;
        this.isActive = isActive;
    }

    // ✅ Getters
    public String getWifeName() { return wifeName; }
    public String getHusbandName() { return husbandName; }
    public String getMarriageDate() { return marriageDate; }
    public String getHusbandPhone() { return husbandPhone; }
    public String getWifePhone() { return wifePhone; }
    
    // ✅ This was missing!
    public int getIsActive() { return isActive; }  
}
