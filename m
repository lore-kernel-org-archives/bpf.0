Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874570;
	b=SCnIIzL1ikzPJatQhXyZclUVPczDEX5A1WoWPFgxcpAO43+0DcbBLB+r3IdlNWMXVxne
	 rTyUrtQ64Qx4CYFbERnmbuK0ywFcvUxl431tAsBogBtT9Bx82vFiQ96p7FNttxGavudbB
	 vOSGekTdlkn4K8em071yZgvGiHilpi8nUyfG2KwE1or92/UqsBwPp8FikmjxK+lZBYouD
	 VcIzrHItU5Sjv8CCRuhaLPReGLtwCgdYt1O1lnURrA+8H326dcZ+sVtq2NJDVyLzTWRD3
	 NjvLakUEOUT+zENY96Jr6VytvEpw3VXj9EVzxkgr5EVHZ54NVHAtGMlVs6vjZgITBXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p65OJfxOJwAkDRP9MvvRG67rGr21tvfQxIO+oYzWDmg=;
	b=H5XXvwHfZUV5vuE4B8CNSMYEqMw30b8aj/AjFvUeRRgBiOcSSPnaYB7RFUqRxWPtFbTb
	 djuJf1hGNt1F3ofMtiXhzJOpctvmIQe0RMrKoYgV0aGGhCw96KIMU1gXzQAhhgoLD/0f6
	 AM8yHEabEgEIgIT8lsqrwWpxV8vKaJ5qQuzCRAa7HhIFm6UQtVn+8qUoIbArAQ3357F56
	 iKcxaQTsisQe+7DmodReloCUBjT/u+Fku1dxg1IW/tKpKBDWO4szp1aOWX+e7cuYC7JBK
	 CDHKihbYN55rYGbLoF9Nbu3Cq6UzUlNg7Vdzi9bopeHJGeH0vf8L0fYX9GXuoZdqtZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4B5HbkC;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92326606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 03:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92326606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4B5HbkC
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cdb684859cbso990669a12.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 19:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796874569; x=1797479369; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p65OJfxOJwAkDRP9MvvRG67rGr21tvfQxIO+oYzWDmg=;
        b=D4B5HbkCsA6Z6rD5q688y1ckogo2aWFpeuTqZP4K5clUbuHHZZR7dqn/tfUB2Mpm0M
         74JWLe26aSs6pCQt87LX0xsLMi/v1hBUEFl+MyNnzR6nanXSlXcLqgMQPVcVUgQRvHac
         lG5G19bB/uqLY4nkRBQm/Lu0sMWIfptV6PMZwxJhCE/PB8hSztcjFTDF2eyFVB2G+ADj
         pCgHAfA1NZjE2cARPMAhBSbl07EiG2zMLEGOllNwPxAfFBNci4jHWjvFJBnychkgIAFB
         oKREfx6sH88J4MzNlxbbdSrMiyTRommsJ1CgEW178pcwsrFJeTBKeSGDfnfV8ZZiYu3K
         +KqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874569; x=1797479369;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p65OJfxOJwAkDRP9MvvRG67rGr21tvfQxIO+oYzWDmg=;
        b=GgAalPIQDfSX0FVJCvAMVlcadx6pa3k16YaHdv3K5iMIuDafCmlAYEZEB7b28KF+AK
         JAOmfvFGc3NdWENalkyNd3yIxCQwdhhFWcU9ES4UU+NE7DewZOnTkYmNZHJpUWgyAwGZ
         ga6zgHnaq5SOkrOzjj2Xn6l7DFqb9YNbPg/A25dbmkUyt2OWA+6hYP1OKKmqtN0pYJ6H
         iQXTUaP6PPjFdI2KqSXzkZV+XbQqd0APL5oKUTCabtHwZdGsYLNOT3S//2rfDrpqv2A6
         VPqG0GZ3XGNIkhoHMvsalbuobiA9IaO4mFSHtG1Ssh4Lg17ezJkCGvoQ8nhyX6nDZ7QM
         xK5w==
X-Forwarded-Encrypted: i=1; AL+hErGFkuBykgePDZL3dder9pq7H4lvj3Zu1PraN1Ovn6h39zudcyfuYJ8UtJW9DaaKOWwg3dU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZwmWVEjtRCZ1r5+sWgJkwxZpJ61STZ+WFvMVc47gzoev8/YdC
	uLcz5nAZWLMnhDnL2nKTl2Xs8KX1M03zSwoNRTLKqEgh2yp3/pwdETST
X-Gm-Gg: AZFdTZcd5R/hnEmixCWhwnPZ6IShoYIgehR5dOA3Ao7FilH3yySlHBBDsFWtNjRswcM
	QpveHhYXpL/4AncvxwqD27tpLnEkxGxMj6n/tNdo2tx+LWmqO+hmd2mjXl/ry344GKR0pFiqgUr
	SnTzk2/XxaMZbUnfQ60Eotdbg8wkPBtoHc3pWJaru0FC2tB/OxW4xWDIGDJUmY/2q/D8r/jxdZ9
	IhZREXheDH0pKZ7h/JYoA2zqDiqOo4MUw8hkkXMvS9WpC2jCKkBun5e3fEsWVb1inBIfm4tUA/O
	hG3YDYCgLJVXPjJ/v95aMe9z7e7T/s/bPf5+ashsuCK4EfxGph1trk1n4QEBuk9wvwHu3JSaZMd
	bk4VpQxTRTG8ZRIZJCT6SoriFA2iWdQ+q97BKSQyjNujCgFypbbe/DffTIfPBP5PO1fNAmQRh5Y
	US64mov9mAtI+JC9VGTiK7NYwh2n8ex+XhC6eDCHVQFuT7a4SyTdTsf45J5e7ztNkNUr8pAXneZ
	WldvHIJXysWrYHhBN4QuL1BvyJrP3xNJblDzMfG4rxrOqxOGettvdBcdUu5S9y0SJ1/jSyY5RXO
	H8cHo70+HXE/3PAmKWTErZ2ijOKUXjRwDANpYR/FRuoDj0VXEWZRXZ3pFqyU5c5g2hu4xAGnysI
	fXm9Xc2T73uNflCeN
X-Received: by 2002:a17:90a:701:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3b86f35a720mr3350813a91.20.1796874568810;
        Wed, 09 Dec 2026 19:49:28 -0800 (PST)
Received: from secrnd-cstp.tailb7f510.ts.net ([125.131.91.97])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d357d62sm1814983a91.5.2026.12.09.19.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:49:28 -0800 (PST)
From: Sanghyun Park <sanghyun.park.cnu@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	bpf@vger.kernel.org
Cc: Sanghyun Park <sanghyun.park.cnu@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Cong Wang <cong.wang@bytedance.com>,
	Qitao Xu <qitao.xu@bytedance.com>
Subject: [PATCH bpf-next v2] bpf: Do not trust arguments of post-callback tracepoints
Date: Thu, 10 Dec 2026 12:48:42 +0900
Message-ID: <20261210034842.2983439-2-sanghyun.park.cnu@gmail.com>
X-Mailer: git-send-email 2.48.1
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

Some tracepoints fire after a callback which may free one of their pointer
arguments. qdisc_enqueue and net_dev_xmit expose an skb after the qdisc or
driver callback; workqueue_execute_end, timer_expire_exit, and
hrtimer_expire_exit likewise expose work and timer objects after their
callbacks. Their normal probes only record addresses, but tp_btf programs
receive trusted typed pointers.

For qdisc_enqueue, CAKE consumes the original skb when it splits a GSO
packet, and a BPF qdisc can free it before returning success. A tracing
program can then pass the freed skb to bpf_dynptr_from_skb(), which reads
skb->len.

Mark these arguments untrusted. The verifier blocks calls that require a
trusted pointer, turns direct field reads into probed loads, and marks
pointers read from the argument untrusted. This uses the raw_tp_null_args
0x4 bit added by commit 2c517088d2ef ("bpf: Do not trust the neighbour of
tp_btf/neigh_create"), which is also required for backports.

Fixes: 70713dddf3d2 ("net_sched: introduce tracepoint trace_qdisc_enqueue()")
Signed-off-by: Sanghyun Park <sanghyun.park.cnu@gmail.com>
---
v2:
  - Mark the other post-callback tracepoint arguments untrusted.
  - Clarify the untrusted-argument comment.
  - Generalize the subject and changelog for the expanded scope.
v1: https://lore.kernel.org/r/20261209084001.4075815-2-sanghyun.park.cnu@gmail.com/

 kernel/bpf/btf.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index 3597ba1b55943..12d03ad13de4f 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -7501,6 +7501,12 @@ static const struct bpf_raw_tp_null_args raw_tp_null_args[] = {
 	{ "neigh_update", 0x10 },
 	/* snd_firewire_lib */
 	{ "amdtp_packet", 0x100 },
+	/* These fire after a callback that can free the argument */
+	{ "qdisc_enqueue", 0x400 },
+	{ "net_dev_xmit", 0x4 },
+	{ "workqueue_execute_end", 0x4 },
+	{ "timer_expire_exit", 0x4 },
+	{ "hrtimer_expire_exit", 0x4 },
 };
 
 u64 btf_raw_tp_null_mask(const struct bpf_prog *prog)
@@ -7714,7 +7720,10 @@ bool btf_ctx_access(int off, int size, enum bpf_access_type type,
 			/* Is the current arg IS_ERR? */
 			if (raw_tp_null_args[i].mask & (0x2ULL << (arg * 4)))
 				ptr_err_raw_tp = true;
-			/* It can be NULL, and programs that do not check it have to load */
+			/*
+			 * It can be NULL or freed, and programs that read it
+			 * have to load
+			 */
 			if (raw_tp_null_args[i].mask & (0x4ULL << (arg * 4)))
 				info->reg_type = PTR_TO_BTF_ID | PTR_UNTRUSTED;
 			break;
-- 
2.48.1

