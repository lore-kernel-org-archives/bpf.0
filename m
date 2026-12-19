Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709191;
	b=HdpIH7ZnYFciUYayN2yv4U/VkZzzjCwj0L5gM00rP0oc+LNXue4RFRAGy/rsflLTNXvg
	 HR5eAOIVngOiHLBMLRAhP1dfC2K2UaLUu9+QBTs9X4rHxnCHInxjpCoDPHd3JlwupYV90
	 khk5oOrx7EiWS4ZP06ulI8KcrGo+0vXJMacHtOJfR6np/ASKxdeNY162s5Pc0EUXq5FNr
	 xWXYtFlydsE+LwgXFmjJoYaeaiNWmEUrEWil20mYygHly0XzTZIDgZJ838gatwG31NXwb
	 BxvQJbg09XKmuJxCERNwq1RONKFf0m8XUgfzYvRxgt3SYAG6VFyMrwU6325Q2MLf5vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=M+38eVzIXNMLdyfYOevhJ4AXYWqsNXLC2gCJJCiwF3g=;
	b=F/UdGO59YnX9Y/bJyZj0tmIyhThNcY+sETqh21x9n8GaVcC6cay0Tc2uwMb23kNT4deM
	 V/qRmC9lFDjiARSUKIIbDdlpPTCpyTyCfzkFMxZ672uCwkblCi1j8Q/ZNt/yuLOoOEAJG
	 mSmj107WoNiU60VsynlP8kN6WZBXVTM+cRnGryBr6cs7l88OHfUqFa+iVKWApDKhKkovT
	 aJzs24fUSJ2SOdSEXFlwHrCIGi8/D8jhUNzzuv6Kef/GiQ2dAfGKOqf2EzO2/H/mo+jgu
	 z0gh1aodThAn0ba5Ug7nnnx4lZtCSTxzQ6K061jofxblRIzC9unFnec0VSbyQFXHpXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oVuvHtMo;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059D8606A333
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 19:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 059D8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oVuvHtMo
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38aa699ce1cso513830eec.1
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 11:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797709190; x=1798313990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M+38eVzIXNMLdyfYOevhJ4AXYWqsNXLC2gCJJCiwF3g=;
        b=oVuvHtMo2WFYJdPaxYESVAzMIrwbZWxr83OfUXPfhGBQuu3IxyKkWJmlzekscsh86K
         EtssnM78cqDs54jNVbda2LAPBtWPhw6k8PTIaX+k432utKoblKXPO3PTbTMDuVSHwZ6+
         GMjiNuF4aqiJMZ0uep/QmwH0blCcWcIGRJw3KzRRhgicJeF8pgjO1Qfz/biWcbMppq0O
         YWPBPIDtPcALq2YANeB387KOWNa9RgeFIdgdZCNj2ZqF6ggstaLQvky4cRQKRmhGABov
         dHsad2NAe40grVMBmFe7XQxuDkMVHrfLLmhFuyBmMa3sSccSgImCboJChE3yzAG0aYwN
         enVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797709190; x=1798313990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M+38eVzIXNMLdyfYOevhJ4AXYWqsNXLC2gCJJCiwF3g=;
        b=dQ0S2Kjs86riE0hkFZi4Pl5elBXYLZcrDjWx83q4geucXdEW4OZCLfASlP4CKXYCPR
         8U8ksKnEwR/3StEX0McX0+rjwqKVaU9vXu6y6MtqwTKrUhXqMMyb1Tx2T5X0iJCWfNf/
         0uRBpRvtEe9tDO1FlCiLdB2B3J9n7u38uvSaP6VtFCKOOZR/nmn5Fpzj0HFJFhvaNdru
         kNe9OpGyIVOz84j1I+UKBhFT+DQ7vA4DDyqV71C3tvN0USZxIVMB/7rnASGrdioGtPyQ
         zHfUTwHY3xEV5mwJULUq7LR8y9S6dH7Gr49U7UbmNNG5kSvhxD9HJ3bKfbU7hemkMjIW
         Vrog==
X-Gm-Message-State: AB4q+uGzhvr7AMnYsroGCnUuX518nleWL+lz8XTVTosa1bitzCPtlx++
	eCQ7Yd+91i39sFDQa4Pz6BD4v7wLU/QseX+VxM+C39/DFXpqxCTgWzXj
X-Gm-Gg: AZFdTZfM9vWDeN68mRXn5i4IYOXD/Y6EqfjhausTrWbMnAaBCKbWuPMi+jH2XAb16Pf
	e87nEDj/RbtJf838EHtai7/u5LiaDzL+uCgLZkqXyPCxwExDwaLST0uKastH/Zg5wymLu8Mtq1r
	nx7x9VXF1CmcTsMT8tOj/RE7/KCkuhOWekZt5bln2FpRrJrxpyZzrQMHcdZaUn2xDlKHXqo0Lsw
	HwWjsCFAtledReonCjO9DsoC8IbKObRJKZGBeRDmZLixN1YCkqnZ19zvyIVkBWtNFze2rYMTtVT
	j7JiUY75C4GyBzkIneQ/1iXK8IKv1lAx2VknY9cekXIkBZ6vhvgHfpmneANWwCXKRBCyMHQpwWW
	+Ua2M93LI6/VYqxunhJJgnEV+6Tiirrtu+5rpUIG0P4QIw7Mu/ozOwmUa3p5bjKpXZsLcKc1WGC
	hDOGr28FRwSmXFfLzZQntTp7aA03v7D7YplBNq5ZzvbqIi0EfBCZcA9PHZhRIt4wZECBdA1oZRg
	WfX5hB3iggqQMFcT4UTXei8cJScbyFNMgBFnJ1o4+88Yjnpp1FAw8vNJu8mp88qVtKr33+mSz/k
	NenZGD9zxoJNByg5o56CGomLdQZFGhA2WN30Q/ddLdIGt5DoD09x3leGKjdvOGJi1ikZpqS3TB3
	+PBELA2AacNDL6hb3Cm41i74=
X-Received: by 2002:a05:7300:4305:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-38a9a0d3c54mr3744631eec.7.1797709190014;
        Sat, 19 Dec 2026 11:39:50 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade2d5sm8049138c88.2.2026.12.19.11.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:39:49 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+c4bff1ab7d214997@bugs.sh,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>
Subject: [PATCH bpf] bpf, lsm: Reject sk_storage helpers on untrusted hooks
Date: Sat, 19 Dec 2026 11:29:14 -0800
Message-ID: <20261219192910.1142731-5-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

sk_clone() runs security_sk_alloc() and security_sk_clone() before
clearing newsk->sk_bpf_storage or initializing newsk->sk_refcnt, and
sk_prot_free() runs security_sk_free() after bpf_sk_storage_free().
bpf_lsm_func_proto() exposes bpf_sk_storage_get() and
bpf_sk_storage_delete() to all LSM hooks, and
ARG_PTR_TO_BTF_ID_SOCK_COMMON accepts plain PTR_TO_BTF_ID without
PTR_TRUSTED, so calling them from those hooks hits uninitialized or
freed socket state:

  BUG: KASAN: slab-use-after-free in bpf_sk_storage_get (net/core/bpf_sk_storage.c:244)
  Read of size 8 at addr ffff88800ee8e500 by task python3/127
  Call Trace:
   <IRQ>
   bpf_sk_storage_get (net/core/bpf_sk_storage.c:244)
   bpf_prog_1d4816f59791fee8_check_sk_alloc+0x43/0x60
   bpf_trampoline_6442563747+0x65/0xfd
   security_sk_alloc (security/security.c:4577)
   sk_prot_alloc (net/core/sock.c:2284)
   sk_clone (net/core/sock.c:2517)
   inet_csk_clone_lock (net/ipv4/inet_connection_sock.c:1217)
   tcp_create_openreq_child (net/ipv4/tcp_minisocks.c:550)
   tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1700)
   ...

Add bpf_lsm_sk_clone_security alongside sk_alloc_security and
sk_free_security in untrusted_lsm_hooks, and reject sk_storage helpers
on untrusted LSM hooks and freplace extensions (prog->aux->dst_prog).

Fixes: 30897832d8b9 ("bpf: Allow local storage to be used from LSM programs")
Fixes: c0c852dd1876 ("bpf: Do not mark certain LSM hook arguments as trusted")
Reported-by: <co+c4bff1ab7d214997@bugs.sh>
Suggested-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
Context from prior netdev discussion:
  https://lore.kernel.org/netdev/20261207171102.3101477-1-bestswngs@gmail.com/

 kernel/bpf/bpf_lsm.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index ae23511fd811..3200f4b342f5 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -262,8 +262,12 @@ bpf_lsm_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
 		return &bpf_inode_storage_delete_proto;
 #ifdef CONFIG_NET
 	case BPF_FUNC_sk_storage_get:
+		if (prog->aux->dst_prog || !bpf_lsm_is_trusted(prog))
+			return NULL;
 		return &bpf_sk_storage_get_proto;
 	case BPF_FUNC_sk_storage_delete:
+		if (prog->aux->dst_prog || !bpf_lsm_is_trusted(prog))
+			return NULL;
 		return &bpf_sk_storage_delete_proto;
 #endif /* CONFIG_NET */
 	case BPF_FUNC_spin_lock:
@@ -417,6 +421,7 @@ BTF_ID(func, bpf_lsm_namespace_init)
 BTF_ID(func, bpf_lsm_namespace_free)
 #ifdef CONFIG_SECURITY_NETWORK
 BTF_ID(func, bpf_lsm_sk_alloc_security)
+BTF_ID(func, bpf_lsm_sk_clone_security)
 BTF_ID(func, bpf_lsm_sk_free_security)
 #endif /* CONFIG_SECURITY_NETWORK */
 BTF_ID(func, bpf_lsm_task_free)
-- 
2.56.1

