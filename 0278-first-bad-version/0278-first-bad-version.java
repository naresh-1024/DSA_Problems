/* The isBadVersion API is defined in the parent class VersionControl.
      boolean isBadVersion(int version); */

public class Solution extends VersionControl {
    public int firstBadVersion(int n) {
        long st=1;
        long end=n;
        while(st<end)
        {
            long mid=(st+end)/2;
            if(isBadVersion((int)mid))
                end=mid;
            else
                st=mid+1;
        }
        return (int)st;
    }
}