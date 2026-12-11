Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992513;
	b=MHhgC3MBu2ASX0bDl6g3qbxvjks30OycAWCkwIXATwrqqYhCMUxYgNAzlRffstK8fBLC
	 +buD5ATye7b0OJfGRWIt1oOR8A2vaTBeN5U8HfmhN5MjhAVonQvfUM20+Iko2BpTVm07r
	 zXWpdAB9w4xkSZ4WInWr8tDSkaep/BcPH5J6NLB4gUxtFyuwOW2xkbq+3Eaj88emBDHsL
	 DM6X23JIJrURW2dgIV/y3H1Sac0FPRR5cx3EQo2N2axWQMKSPWIg596PSMtgjTTTL/9W9
	 cBkKOxJpeZ289P3zjJsocSaCzdom0Rt1h6I3T2T7kYbqO0uhJ7nObepEwUcmqy8Ldog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7hh35cgB5llKswE3VizO6Qa+EsuTShr+rL3Q+ZzZPGc=;
	b=eW8lAJ+OlqGOdv1HLzg132kiTp2d9djcN03eGelq2DbZnNyAStu0CEnnoa5zZWSK9X0s
	 AXGGTamOQG/bdbMJpgTeYLWQMHyaydlPCE2fsQDmtUMv8T988qfxXbB5u1wfS4kD1IdQd
	 M0LRq9JsjoFy4WgT4Q/GgGGjZ2bQCWcLDA1H/zC5vaUG47JkPS//ZiSH2y7moTPgAr+x5
	 kEdF0kjlbeOce+oaeClogdb+FmTZlTUrh3U4tD69Qa9QlKO6l8S1PrDETxqBv83WgIuW8
	 bisnutCSth6SBo5mbXdBRzULkQv6XQGxpTDgIa6Gzj5+JSzyPtzzfeilc8AkYloTrwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=B4lkSUk4;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA78760A2600
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA78760A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=B4lkSUk4
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e47347279so499795f8f.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992511; x=1797597311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7hh35cgB5llKswE3VizO6Qa+EsuTShr+rL3Q+ZzZPGc=;
        b=B4lkSUk4inMgfNHrnizyJPPFBvICJqjl6Q4wi2xMc7K5rfpKqFGnUJS4m/W7D36PRH
         PD6vbTvIAS5Ai/so27tvov/1JDDPIoUleR4WU29OqIw8qni/GoZyskEseMPEmtWFcnRN
         w+g0YSk25dg+mjgfH8q+VTv0k5cGcCaW6QQfkjFH7JU4WXCFmQS7uZPj9EUNTb3ElhHd
         TTqFtoDiT7iiQ6kS4hQL2jc0FjgfisOdr5CSmVJ65gMgCjFAs0vdlzfdYaV0JqoBv6Jo
         u8+n3nzLMOaENwpxoqJr3cGJlKpt3tm1iMNA9J7YFElHtNguSSY206LlxQylKsf6fDQV
         zXGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992511; x=1797597311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7hh35cgB5llKswE3VizO6Qa+EsuTShr+rL3Q+ZzZPGc=;
        b=CmhKoeapYUd3qHhHQCeC0T1z1kxrEO50ryBAWOpyvZ640u3/RG8j+Uj60WR7ZEXA5N
         nbu6GRA7TeUYsATnNihIYLEBDkdvdt98Yq1x3piD+4v7y2ZXPbwVtWxBR8wiVKQwV4lX
         gzs9M2q9/JoQG8jLzDYX0gDC/zDn8qP1Kk8ZKkQzTfPXioXddM0IWNnvkeEduoYaqKRP
         noWkjq1sSplpmiCS3rMGuVibpzqgXl3UM07D3MjL/Ry4qH+DQc4ZmgBn7xQ2WOQZOtsf
         ymw4lZhUpQJ0rFIHjiSiAJqVz/a3m93qp+wUru+aV3tOAtGRHWf1NbLCmM5zZJ1pRP5l
         YtaQ==
X-Gm-Message-State: APuU4Z+egeb4Gx20FcKRBT/jRDUul975dvV0mU0wAqQcEiJSrMMAP7YQ
	LKp+m33T3ckJADpDIpBocpkFb5cira204j3G9Yj+/7kwTPvHSRrivNcrZ3svL32AqlDjK6/iVUg
	P9dxwaZg=
X-Gm-Gg: AZFdTZfUeaOmQpzrdKplJrivfF9jyYrRfxPiJeNfMRNdiLhvu+MTEuWHSNAnHxB+qnY
	dET/Imq3BkE29e5XuHMfBtBBst32NksYWspu9+GFmpPBuh7LvpDAr9wF4ApIcOckpJLGuJ5k7XN
	J/BVFsVguigew5IYW7LlegO+2QevTi6PSXNxHCOImnxVOguV6UsV8RRJZsS4T2ZsB0xQX+HLqIE
	9Clj7xQoa7mHPCQRxc7HwSTBe/s8Wge6zuhenXV/IbnOXnGQxoDo+JBSbFhLYCZQTOvp6Jr/VIg
	XWijUFOI8IZKZd36T4PAKdencuIoczfxCPYoRIooMOfpz6cHpqps91+oV2F27OE/EvKYJ4M/cxl
	G0UO3Xq4rMcTHTiZg64vcAk9OorDIHQLJE9Wv62q0FbcL5B2U3D4nUH7Z6NOVF/G/R6fcw6Vvkj
	WPYE3bF76NGpC+eC5yhEvzwqFf9UjzicnPJxK4Q+mU1yLhlRsQyvu2D48Iv9gN5uOG8hIVVFcfs
	PGlHNgMmduh/nUFtSCKCx28W0lUt+wFnhJAFIrDwoFxH7eyIoJhVUBldKJzKeVwqeCkn9ZHJPFs
	DVW75ewBOqHQIUPTDn8ImEC2yvz3BiamCkmlUAEHFSuTIoENVic=
X-Received: by 2002:a05:600c:c176:b0:4bc:2f03:544 with SMTP id 5b1f17b1804b1-4bc2f0308b0mr17983485e9.2.1796992511283;
        Fri, 11 Dec 2026 04:35:11 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc2a4b80e4sm45223875e9.12.2026.12.11.04.35.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:10 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next 09/15] bpf: factor out per-member mprog query writes
Date: Fri, 11 Dec 2026 14:30:38 +0200
Message-ID: <20261211123044.4037985-10-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211123044.4037985-1-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

XDP multi reports the same per-member fields as tcx and netkit, but
also reports a legacy program that is not stored in the mprog entry and
marks it with a program flag.

Factor out the per-member copy into bpf_mprog_query_member() and let
the caller pass the program flags to report.

No functional change for tcx and netkit.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
 include/linux/bpf_mprog.h |  3 +++
 kernel/bpf/mprog.c        | 55 ++++++++++++++++++++++++---------------
 2 files changed, 37 insertions(+), 21 deletions(-)

diff --git a/include/linux/bpf_mprog.h b/include/linux/bpf_mprog.h
index 4c774c8508ee..a6b45e9da3c5 100644
--- a/include/linux/bpf_mprog.h
+++ b/include/linux/bpf_mprog.h
@@ -351,6 +351,9 @@ int bpf_mprog_detach(struct bpf_mprog_entry *entry,
 		     struct bpf_prog *prog, struct bpf_link *link,
 		     u32 flags, u32 id_or_fd, u64 revision);
 
+int bpf_mprog_query_member(const union bpf_attr *attr, u32 index,
+			   const struct bpf_prog *prog,
+			   const struct bpf_link *link, u32 prog_flags);
 int bpf_mprog_query(const union bpf_attr *attr, union bpf_attr __user *uattr,
 		    struct bpf_mprog_entry *entry);
 
diff --git a/kernel/bpf/mprog.c b/kernel/bpf/mprog.c
index b756931a00c8..7838cabc61ff 100644
--- a/kernel/bpf/mprog.c
+++ b/kernel/bpf/mprog.c
@@ -395,18 +395,44 @@ int bpf_mprog_detach(struct bpf_mprog_entry *entry,
 	return ret;
 }
 
-int bpf_mprog_query(const union bpf_attr *attr, union bpf_attr __user *uattr,
-		    struct bpf_mprog_entry *entry)
+int bpf_mprog_query_member(const union bpf_attr *attr, u32 index,
+			   const struct bpf_prog *prog,
+			   const struct bpf_link *link, u32 prog_flags)
 {
 	u32 __user *uprog_flags, *ulink_flags;
 	u32 __user *uprog_id, *ulink_id;
+	u32 id = prog->aux->id;
+	const u32 flags = 0;
+
+	uprog_id = u64_to_user_ptr(attr->query.prog_ids);
+	uprog_flags = u64_to_user_ptr(attr->query.prog_attach_flags);
+	ulink_id = u64_to_user_ptr(attr->query.link_ids);
+	ulink_flags = u64_to_user_ptr(attr->query.link_attach_flags);
+	if (copy_to_user(uprog_id + index, &id, sizeof(id)))
+		return -EFAULT;
+	if (uprog_flags &&
+	    copy_to_user(uprog_flags + index, &prog_flags, sizeof(prog_flags)))
+		return -EFAULT;
+	id = link ? link->id : 0;
+	if (ulink_id && copy_to_user(ulink_id + index, &id, sizeof(id)))
+		return -EFAULT;
+	if (ulink_flags &&
+	    copy_to_user(ulink_flags + index, &flags, sizeof(flags)))
+		return -EFAULT;
+	return 0;
+}
+
+int bpf_mprog_query(const union bpf_attr *attr, union bpf_attr __user *uattr,
+		    struct bpf_mprog_entry *entry)
+{
 	struct bpf_mprog_fp *fp;
 	struct bpf_mprog_cp *cp;
 	struct bpf_prog *prog;
 	const u32 flags = 0;
-	u32 id, count = 0;
 	u64 revision = 1;
 	int i, ret = 0;
+	u32 count = 0;
+	int err;
 
 	if (attr->query.query_flags || attr->query.attach_flags)
 		return -EINVAL;
@@ -420,11 +446,8 @@ int bpf_mprog_query(const union bpf_attr *attr, union bpf_attr __user *uattr,
 		return -EFAULT;
 	if (copy_to_user(&uattr->query.count, &count, sizeof(count)))
 		return -EFAULT;
-	uprog_id = u64_to_user_ptr(attr->query.prog_ids);
-	uprog_flags = u64_to_user_ptr(attr->query.prog_attach_flags);
-	ulink_id = u64_to_user_ptr(attr->query.link_ids);
-	ulink_flags = u64_to_user_ptr(attr->query.link_attach_flags);
-	if (attr->query.count == 0 || !uprog_id || !count)
+	if (!attr->query.count || !count ||
+	    !u64_to_user_ptr(attr->query.prog_ids))
 		return 0;
 	if (attr->query.count < count) {
 		count = attr->query.count;
@@ -435,19 +458,9 @@ int bpf_mprog_query(const union bpf_attr *attr, union bpf_attr __user *uattr,
 		prog = READ_ONCE(fp->prog);
 		if (!prog)
 			break;
-		id = prog->aux->id;
-		if (copy_to_user(uprog_id + i, &id, sizeof(id)))
-			return -EFAULT;
-		if (uprog_flags &&
-		    copy_to_user(uprog_flags + i, &flags, sizeof(flags)))
-			return -EFAULT;
-		id = cp->link ? cp->link->id : 0;
-		if (ulink_id &&
-		    copy_to_user(ulink_id + i, &id, sizeof(id)))
-			return -EFAULT;
-		if (ulink_flags &&
-		    copy_to_user(ulink_flags + i, &flags, sizeof(flags)))
-			return -EFAULT;
+		err = bpf_mprog_query_member(attr, i, prog, cp->link, 0);
+		if (err)
+			return err;
 		if (i + 1 == count)
 			break;
 	}
-- 
2.47.3

