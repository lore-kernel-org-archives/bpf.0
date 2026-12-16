Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423694;
	b=rk6i022W/8AhB4kynvTuWE3H85ZVsfdQKPCFqBuuwoVboktWTcNcOVGhyBpx5OK4Tiv+
	 GD+5MuyI88pNc7RIHaF1AfWokF6vQZW2rDRfTmDv4pCZX8B4ewOVM1WEPDMpEK5GrZYBV
	 1Io6t7Xf6sUb4v5UdXZ7EoSWOXpjjH1+XEzNUC03TRVYTXNtzNYGKsml9BwCLVv0tgnnw
	 IZ1lzYJcEz+yNI04SBhpTJ5wURQiPCrHUAd0wEamTT1X+/39MiE0jq9H9KGubgHP2MIpS
	 uBVVWUf6mmaqo+VS98Shm/TVCqQGmbR6cqvhDe24jmo0dUCn/SATAqVEuP+ClR7zVIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=328nPJ8k11tyeKhCv8dP353J1Fl1DlCFdvDvnCB7XQ0=;
	b=Kc2OX1lGtNWMsCEKLlmjM7U5plVJtvbbpJPL9vh9NscJNWsZhpMXB5Mcddbg4/8JdiAA
	 /riJIk23KbqyaSCi0R8qH3eQ/htjfim3Il1AVanYMjeBzzu/Q4vDn6ZET0s1jtZLaBXvS
	 0jeU67trMu3mo4es+Dc/zeL/5csg6+TAwfL9qFaioHYgGOsSPKN6pDgazcVdY3bveOxlI
	 CoyipNsqJtDHNu0GHCQcLpUew5tqCilcl74e9mAhGVQIVgmADCBnDjkiUSX0gj03MIKxm
	 Fw5Ed78m6BsHkjm7VBTTKkyTFa1Aq+uEBrs2HKQDE1+1USQQ2MxVP3ip7/8kfSCEE/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zeZ/EXFe";
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FA4606A322
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28FA4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeZ/EXFe
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-93f269e335eso190249685a.3
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 04:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423693; x=1798028493; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=328nPJ8k11tyeKhCv8dP353J1Fl1DlCFdvDvnCB7XQ0=;
        b=zeZ/EXFe3dZGzleYB2xpdFSGjbY41y/VrQLpbBxvD1b296sUG5vMf7hqFxR9yZU5yi
         xVmpHhLPDWiYRBkOKdxI9rhzJIZnXYzCMI9XjP3FxxziJhxsqO3KVEZN8tYbllDTrJL6
         a6TzdVkCbU3++0UXuwRwFBiZCqCuXIz/9iF7R8ttHP4C/81xy2xrpP0O2MoGK2fFto0g
         b+Azc57MvWRG8w8uTR8ncfQd8qdNZYm+UCVUFZarwBsObFcLeg8VYI3N1q0OEig251Vy
         2eXFIUBbOwGxjP710J20Ppf7QAarhfI5hHsoav+X8Fp2idFST7iuwJHEeGnzivXpkxOY
         UzKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423693; x=1798028493;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=328nPJ8k11tyeKhCv8dP353J1Fl1DlCFdvDvnCB7XQ0=;
        b=EkCKsMUydwowlvSx11eBPl/BtRuFnAeX6L+woUOgVNWkEDMLwUqJisEYetqrEho+22
         TDk+dRMYZkG328kJA989GVlXJixkz/15rDWpFeuN24pd1pckSq47WWhghqDcCFeo9itG
         Zz2Qn1OLlXH4iBAOelDZyx4StMymWRIZk1zviklyIJ4tX0wmp7UtFtUTRNixMvofIR41
         sbamCnCT5O7PJgjcpLuFsLxotktm1VnzKKE+E6NtbNrh0G8q9VKugvvavJWfE+rzPt2P
         PXeoRJZQPqP+LA/SuSrq/f1CwVDKtmK0eCkQZLfzmuCEiXFXzDDqB6fTmdISneWrY+qV
         LC8Q==
X-Gm-Message-State: AB4q+uHQ+La3iuksFWiBJn5vShjhnZDRZvRmB9WDigfwlK5zNmtrFlfD
	eC1Nfex6uuHxIhMMQiCDGLUSIr9C53kG3oFJtKZOM9SeB7nTBc8UGQYS
X-Gm-Gg: AZFdTZd47ck2i8TwOD3aZPWvc44G/IJquh+IOekIL74X7V46zIUDC3JIx5rjc6OOCIR
	n0q/xBaMZsEP8bXQ4AuE5JjqfjzIVq6iKf2ELMacPhZpHqnZHaj0lsITQMMqCRu0NGVy2JqLanx
	YX9o+KhyBVUhZ8eL573VQEWnPbnOFYEyIhLeyZ8Wy86xR8joZio5yxyzlpkmGuW55UysrSmgMLV
	Mv1XTs2G4GLgsKqYQmTDf3dOQ9PbE2CYnBIqnMVpcLzQxxMmNKWwd/5WZaX5qYQ6kxPfWnLbKFr
	5vxXdkjtY6+xRZYoWvUPCyIgGVo9XGh+1XAME6qngnDLdJlyKV/FZKWdrmdfmspg5l159wqjqoP
	I2vv2Slrs6LJ1Ypx3JJOOxh8zHU55IFxvCXg6C3DyZDVVHk9rpEBTab3IIECFj0DbLiGMmNuQyJ
	SB/Smd9Xe5l0o3yH/d64heJ0YVV0VZgrZS0KTQE8Y3BRqm9DTcHhFgSycRfxImHp59zwBx2Q32x
	1vu7jxLIoBMqH6TXbtNJ2YG44Y0gfQV9+XD7pyUy5JLBw7iGyCPpyZ8QY4F1lET4RdaVzgMSq2E
	FiOjJpILvcDETVnity6ns2hQLrdUsZ4pmjpHZ8L9Dw==
X-Received: by 2002:a05:620a:a410:20b0:94c:ac39:47fd with SMTP id af79cd13be357-94d80327588mr209425785a.38.1797423693112;
        Wed, 16 Dec 2026 04:21:33 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:42::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435844948sm17259986d6.37.2026.12.16.04.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:21:32 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Wed, 16 Dec 2026 04:21:25 -0800
Subject: [PATCH bpf-next v2 1/4] bpf: Add per-CPU data, fd_array and arena
 features to enum bpf_features
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-token_narrow-v2-1-fdee7a31c2ae@meta.com>
References: <20261216-token_narrow-v2-0-fdee7a31c2ae@meta.com>
In-Reply-To: <20261216-token_narrow-v2-0-fdee7a31c2ae@meta.com>
To: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
 daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797423688; l=1647;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=WPe4unomer9YAsPmx06t67tvudGHSUt06ignmZ4QwGA=;
 b=C2xaOBjsrSL+gdRmHJhXjxoPdIciwEVTKl9I0vzzV0bCdn/T8YaKoMN7hMhZN7emlbFgZzFo2
 0jPzhcf5JASBDRQq4XsEdmjqPH/LjZVMyRAcOdX5nmeZ1KYv7LttS22
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

From: Mykyta Yatsenko <yatsenko@meta.com>

libbpf probes these features with a SOCKET_FILTER program. If a BPF
token does not allow this program type, the probe fails, although the
kernel has the feature. Add the features to enum bpf_features, so that
libbpf can find them in the kernel BTF:

- BPF_FEAT_PERCPU_DATA: per-CPU global data, from commit 6e61f4f8b043
  ("bpf: Introduce global percpu data").
- BPF_FEAT_FD_ARRAY_CNT: the fd_array_cnt attribute, from commit
  4d3ae294f900 ("bpf: Add fd_array_cnt attribute for prog_load").
- BPF_FEAT_EXCL_MAP_FD_ARRAY_CNT: the verifier checks an exclusive map
  in fd_array against the final program digest, from commit 55f17779d649
  ("bpf: Check exclusive maps once the program digest is final").
- BPF_FEAT_LDIMM64_FULL_RANGE_OFF: no limit for direct value offsets
  into an arena map, from commit 12a1fe6e12db ("bpf/verifier: Do not
  limit maximum direct offset into arena map").

Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
 kernel/bpf/verifier.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index cc2aa0391b435..0bd1816d0ec64 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -56,8 +56,12 @@ static const struct bpf_verifier_ops * const bpf_verifier_ops[] = {
 };
 
 enum bpf_features {
-	BPF_FEAT_RDONLY_CAST_TO_VOID = 0,
-	BPF_FEAT_STREAMS	     = 1,
+	BPF_FEAT_RDONLY_CAST_TO_VOID	= 0,
+	BPF_FEAT_STREAMS		= 1,
+	BPF_FEAT_PERCPU_DATA		= 2,
+	BPF_FEAT_FD_ARRAY_CNT		= 3,
+	BPF_FEAT_EXCL_MAP_FD_ARRAY_CNT	= 4,
+	BPF_FEAT_LDIMM64_FULL_RANGE_OFF	= 5,
 	__MAX_BPF_FEAT,
 };
 

-- 
2.53.1-Meta

