select(.stage == "ResponseComplete" and .objectRef.namespace == "workshop")
| [.auditID, .user.username, (.impersonatedUser.username // "-"), .verb,
   .objectRef.resource, (.objectRef.name // "-"), .responseStatus.code] | @tsv
