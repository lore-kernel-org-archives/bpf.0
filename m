Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459278;
	b=3KaHjxofAchY1SeRxZPpzxq8A8vU6mzuUdbbTWZTSeWqDHiPgUqEORssaN5dqwCxLFUA
	 G7fQrl0BqLa0y8VDIOGKgTUmb/6dzUUpIkeO1tp7YlerSGRXTNJrHsS3cvzvZw32Y+Jcl
	 HaxZMmN3UrlIB1A9CFT0XiswZh2yLP2jw6pW5pLnTSC2Ga38DGi4z9vVKd05uj2c9CTFE
	 mnjRVHprM0VtAeaAGKZtivsb1tGyopovjFwIQlk0ejs0aUR6R032OGRovqwVCN6X/0Ji+
	 L2qj3n8KoIajYj83KzfRNUfZbnJhbt35mkEl77y3k9/w+wbFp2aFR4mXjXSg8yayUyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ecdT5opCgDqafxXeu2OwfTzkaXfJqf5QogN04ClZu10=;
	b=LVKz20DC3OIlTtrOLNgOhyjiCdZBsBedfL3ZeFPMDAnV3XA7xHjfcI04quqhiB8G28Ez
	 5MRvwhCdT/yHdnsYAzMm56pq344pZIpgPYOndYtg4L1o2fiBgaP3sxI5l5+kdvvCM3EKC
	 qRGbcU7NdLoMUnnBPat5U45o6i8OIRN37QpJgS0HX/UuhmWAhZNBbQqU0/S/1euXWy7gn
	 TCoyUX3BTkNolhVIar3co+h7HJNaV4Ae4VUC9JJ0Xcr7SlJJ9QV+SGU3rNh9Lrhn67sqR
	 QpHjbx/2p9t+5hX4/h1XzSUJsqo6JhZIfheX7GVo0fcbmSev94SEfYUnSB1nNZtw8cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4gKi0uF;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4D9606A693
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 12:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B4D9606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4gKi0uF
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso34439565e9.1
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 04:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459276; x=1799064076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ecdT5opCgDqafxXeu2OwfTzkaXfJqf5QogN04ClZu10=;
        b=h4gKi0uFe7TzKarb+tRHqubIm+UVJcJpWcsmC1Ut2nVM0sJHcEqV8CGAN8Wv/5qloH
         w8Tl795/ldbsiL8O7GhTZ1Mg3Wkd/Xj/Zj7q4ms2qsCPeHgJTbXynJ+xPR2UB2hUjbeg
         dvplDkQzQsCe37gBcqNuOSZ5VtDY14yJODMua1SSV1/YAag1EZQ32lRES68j8uJXVPXz
         J2r7GRDC6/LS2a7gBHAgzFa7d5NC+5RDEKlAR9z/mjmvLTz1ojjWa+tCrz3jK35dH4Wz
         f4VEXromc5nBCLAi+Mqr2xBeIjo7rN7C+xnMZ4ez48Nf4IZgYPL3YbEHUZI7ZGuWusdW
         kQdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459276; x=1799064076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ecdT5opCgDqafxXeu2OwfTzkaXfJqf5QogN04ClZu10=;
        b=M856eDGU0QafmZcXIxEmo/hAxEllVRC2Rp/4gEgHkNJtJY18vQ60p4S2I/86M9J673
         kQLAsSgfQLNssauUgAVgngkbQptV2ldad5cRMJ8NOjL7I2GqkoJAl/2CjQmh5xzmZF4T
         th+M1PAzbsLxcJEtu/YvD17hC7McZn9DOUsiueAmg9XFgZOksVilYI0UW9YdwUn4amHC
         Is8GKQDLloC5c1ewluTuELWWo9DmoCBBjyVmSfoy2/yUfEywVAArCn/J+tBWGtZoTEb6
         x72asv9TJ2ODM1NpIrm1yaeA6ph02dKeg5IzgetclWQlb4aER15l3hbcreMQe6rZT/Uq
         OuQw==
X-Forwarded-Encrypted: i=1; AL+hErEdyBVxHghEIN4Ers5tliDRdepThpzmrlb3hCHk2jKDki36YiU+0vwIgnOF5E4EjPYZOtI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuWjI6LzzUp8J+o+lgDjFmm2TSw+nfbGpEayjxyNmjL/lQJZNd
	sw0dxigdY0CT/e+12gJd4WHVx4ntbq21SKUUeDPXHNQH9L2t5m+NuNo9
X-Gm-Gg: AZFdTZeNMKzNiyzEZqIa9oMeUhR0lgOrZfg+SwqDZ3byXq/V2zAdzWFmoPLFw2bkADh
	+Pej9ABDWoaot3HfdWn4okz1g4x4CgNd9trexzI3kjas5xAnpCN8cXplpuAwg0qLdmBdv15+aSx
	4cgzZfwGJXHJFpG39zSISohUCp30IL3TU1REOSVJ+asdE8xA2Ft7O6Fvt+e/f0qybVqu0cerC9g
	LHtIfRLcM3y+qTxVMkcvLODNRPtwM/cEMZsYP4S0wdOB4vjUVNqrWpKPePbM1Iirxe+CVGD0a7C
	d8iNMxJQ2rnqIYjCmFiXGMJprkD83RkEk4hJo8ioCOuLZKxV8SIG6nJ4pQZthfQRQWY23JkIpJr
	mlNL/xbdbHxtHSbfC87iPBC4cHFCuI+NT4LTOv0TY/LI894fFXvqRbRJLBIvcRzSTo837TOMAGS
	QS0UbDClMeuXXIc1bdqbw1KCPcofgzeg/2f19r7lUGsXK/i/YkiN7ndH7HAaAWvWG34tshU5TNa
	INzV0lQPn1GLfZqiz953lZX9cs0NLeEbU1GQSozQ3YjbjBukqEoi0a5JVCKkSa53GElH6tHoVfz
	uFC7GoEjFU9j+IL7/Js3gYT8yr/RoYIfEIss5k8CwUKGmAAuW/M5QcaegsLYIfw7qoMuFVhn2LY
	eu2aySeAFIisADn+/IsnOBd/Knv200aAA3bzMtV48zQflmmTGX2L4Z/dcWSQDv7uAhmab7VPfbG
	wrE5/s39Obqj2OMi3iQy5CDDb8WmWyZvPhc2wFD2J02c7jU+kat3nd72ctzSLCQUfsaYJIOvQVS
	yJb
X-Received: by 2002:a05:600c:3b2a:b0:4bc:9068:fc5b with SMTP id 5b1f17b1804b1-4bdcf8bfc8amr305288355e9.17.1798459275822;
        Mon, 28 Dec 2026 04:01:15 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm482248735e9.2.2026.12.28.04.01.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:15 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Hari Bathini <hbathini@linux.ibm.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Nicholas Piggin <npiggin@gmail.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Lukas Stockner <lukas@lukasstockner.de>,
	linuxppc-dev@lists.ozlabs.org,
	bpf@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/4] powerpc32/bpf: Clear the upper half in a skipped 64-bit BPF_PROBE_MEM load
Date: Mon, 28 Dec 2026 13:01:09 +0100
Message-ID: <20261228120110.57898-4-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
References: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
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

When the address of a BPF_PROBE_MEM load is not a kernel address, the JIT
skips the load and sets the register to 0. But when the verifier inserts
zero extensions, it clears only the lower half. The verifier never
inserts anything for a 64-bit load, so the upper half keeps an old value.

Always clear both halves.

Fixes: e919c0b2323b ("bpf ppc32: Access only if addr is kernel address")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index bac2bf1d4303..df11a67027fc 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -1056,14 +1056,15 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				PPC_BCC_SHORT(COND_GT, (ctx->idx + 4) * 4);
 				EMIT(PPC_RAW_LI(dst_reg, 0));
 				/*
-				 * For BPF_DW case, "li reg_h,0" would be needed when
-				 * !fp->aux->verifier_zext. Emit NOP otherwise.
+				 * For BPF_DW case, "li reg_h,0" is needed. The verifier
+				 * does not insert a zero extension after a 64-bit load.
+				 * Emit NOP otherwise.
 				 *
 				 * Note that "li reg_h,0" is emitted for BPF_B/H/W case,
 				 * if necessary. So, jump there instead of emitting an
 				 * additional "li reg_h,0" instruction.
 				 */
-				if (size == BPF_DW && !fp->aux->verifier_zext)
+				if (size == BPF_DW)
 					EMIT(PPC_RAW_LI(dst_reg_h, 0));
 				else
 					EMIT(PPC_RAW_NOP());
-- 
2.54.0 (Apple Git-157)

