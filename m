Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234824;
	b=t7TOyf1nd/dTnRSE1h+i0pRwzT51vK8U79i9T4KB1JCIbODEdUclhvRLPAJVuTl8Kvkk
	 0Zdd14uAhZ4H4Z+/JZyHcIO7q2fDu33JSoBKkk5/FfrGlNpCp3xcRsl13HDcJ8r3ZyXZo
	 YEuCYD65DYtoHOd16G6c7UU/7Ln2C/OY49MisNT1M8fwt2dqEVYXEMh1rZVMclKdHdkGE
	 7U2zeSerC+tWyZGHV4vaQrvcAG0LRe3YB+3qGfh1GfPLuGdimFnPQYJ6gX1lPWp/LNJ7h
	 /3xLEIE7rfMRjs8ysEBv9agOo1UdZSRwE+SoDjMMwXeNn1XVPia/60osOY3BS/CPAsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=YG8cXQXXXnNo0CZAgT/X2LIWHghAQ+09vBkCYtmQNVo=;
	b=dZ0+PR5RcWtX+8iu/108nqoF7e/hereoaZ9oplugSvjhhEXSANbF/nKp3JFogzgN7/gw
	 5SqoJ3J7W6+VEEfkYcprqNoYG5H47uIAJrbrWKfwxAaw6v/MARmgish+ums9b8i2yQJB6
	 Mqv4YGiISTaWWOOsuaI0pZDCSw0Jb5Xxpyt1QMDNwkoP3BwUBBqrVHLoD0SPLNU6QkrPx
	 MhnpYz7N4l+kmjFsUZ+kuW3MpNIvIOQGrigQfGAGiW/qg0DpptiEfUmteQ6rVKGDaEOL9
	 bXd8Csgdc73rDnl+IMSmiSCFjcff/p2kp+KTFDVw3bnnpHeWDN49DtXji4WiG126Svw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="obm/KIQE";
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DDC606A692
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 18:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52DDC606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=obm/KIQE
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-46617932071so6721733fac.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 10:07:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796234823; x=1796839623; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YG8cXQXXXnNo0CZAgT/X2LIWHghAQ+09vBkCYtmQNVo=;
        b=obm/KIQEJa02dMh5grWkWlsRQ/MUqQnVl5ryKtSjKh+DO2gE7rkGUMQD1vuWHhEYqS
         6mpPX8HvXlIIyYeUsYWDNSYvBLUxHsBNn1bYGHK/7rxekT3jQRR0fzrFec3dhVSNGlHj
         bVOhao5oil+sj+SWZLGL7nXlKqR/rZ8zBKGn3GyvBbwOxAHsHE1tTEE/CAhqfrNGCx6t
         iWqNvlhdYe7Fa0xrNRc3F9HPH7GF+4iDInof3dB1rgKWu0PiCzEyOEh/LygJ9bqlsyRa
         Ekl8hnumrB6jzXDlgBbOBXH0Vth+LJV7o0iA/oAkD0SccpLwiigBBriRpB6g7cjGamCH
         C32w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234823; x=1796839623;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YG8cXQXXXnNo0CZAgT/X2LIWHghAQ+09vBkCYtmQNVo=;
        b=HPwDD0xSKkjbvNzNFIhoUzKwvESJg0+uuH0/vlh2vCPYXmM+KkIZqLJPxsSoFyBEoL
         2dPvQQbGvgp1yjTfhgoPMyUoGHeM7UCxP8cnnBuTRGZWMgHeMN8IWCrVRhp+fFHpu5ws
         nq6xnQSclq6t1an6reUZhi7vp2ERgv0rmPuOyfwICY+XRmRhjg9g18zh5PQglVSzMtEs
         iXsZLfzGdSM1g60TIzpmYibdlbt3i5ddcYylcUw2y0Pm7qAKh+AevEl8djeVwgg8LN6H
         9kKb98sPiVKljIZfiI9Icg6/RqgGvZRh1VNBOwxZCDGCXP8Yn+kjOcnsdEPIPuB1urVX
         LStA==
X-Forwarded-Encrypted: i=1; AL+hErELt+YJXv1kCn9yx0mOSJEOx+W3igjFiUAafP7jE2xp7jPlQmZOOMYdTS5LVpt0VMt0OhI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GREKgLfCK0vPNs8LZt2mp/TN3v3MLOAIgoYsq5PzWhdJgEBzo
	+DyfnrYUjOyMNGR/SrLmTpDtBZIbuhk5aq6pNIzpwT2KpfWBDxCN2Uxwm5m8RjYd12r9/eCQoWN
	E0wIaTPUb3Q==
X-Received: from ioo23-n2.prod.google.com ([2002:a05:6602:8657:20b0:9ca:dc6e:2262])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f48:b0:573:6ee8:2399
 with SMTP id 5614622812f47-57a0a211c71mr44021422b6e.19.1796234822791; Wed, 02
 Dec 2026 10:07:02 -0800 (PST)
Date: Wed,  2 Dec 2026 10:06:59 -0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202180700.3830233-1-bgardon@google.com>
Subject: [PATCH bpf] libbpf: fix return value on memory allocation failure
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Yafang Shao <laoar.shao@gmail.com>, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Roman Gushchin <roman.gushchin@linux.dev>

bpf_map__attach_struct_ops() returns -EINVAL instead of -ENOMEM
on the memory allocation failure. Fix it.

Fixes: 590a00888250 ("bpf: libbpf: Add STRUCT_OPS support")
Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Acked-by: Yafang Shao <laoar.shao@gmail.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
Split out from the BPF OOM series as a standalone fix.
v3: https://lore.kernel.org/all/20260127024421.494929-4-roman.gushchin@linux.dev/

 tools/lib/bpf/libbpf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index fb8a1f07c5b6..e47544c4a0d2 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -14724,7 +14724,7 @@ struct bpf_link *bpf_map__attach_struct_ops(const struct bpf_map *map)
 
 	link = calloc(1, sizeof(*link));
 	if (!link)
-		return libbpf_err_ptr(-EINVAL);
+		return libbpf_err_ptr(-ENOMEM);
 
 	/* kern_vdata should be prepared during the loading phase. */
 	err = bpf_map_update_elem(map->fd, &zero, map->st_ops->kern_vdata, 0);
-- 
2.56.1.911.g883d8bcb20-goog

