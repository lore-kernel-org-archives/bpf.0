Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204202;
	b=T9MOatzZvgsmS1FwlHD0gEfPpQ2spJRucOq/GaMn+haTtQda75EbCWsg7JIJFSa76vFT
	 XmnbdFbyrqGUWauxiH2xeau2pdpy6h1DaiCBM75ej9Nk80Mo/lPXGQ1GApIUCxc6hP8Qu
	 ddENmBHBQiazTkbVv/nFN79aYxY2GZN54EjLWER2w+XeFMmdqcz9jvtzfH2SnA5VjwFkC
	 6s+iO66DHvX/WNNlbAZIsl9HFEb7C1z+/hc8HCK9o/Y7srwwTvFbu6xIV5bAqOyuLuJCV
	 Od7B01MVFFNJtUKgxxHgPikQ0C33riRdmCB76m4dirmMzITH9Vz4vaPspVk9Tl+gQFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9tfhwkN+ohQ/ZihgosNleYIHDRHbRUD7/moAP1kScHE=;
	b=VgHOf1Wi6VbEW/SA6738P/Zuiw9Hg1TcyLarSQsabSXfDofzlpafDFXBuAzT/YP0Rvmp
	 prrsKe5OtnHW9hlG28PsTr1zKI+LxcWirPgq6bQsO69hDN3ltp2W1bkDTt976B6czs1u4
	 SM10eM+Btsb/GckYuuodbRZigRd2+eqfGtTenfY7dsm0/ZS0g01rxK88GovEE3HEEG/oc
	 gYnfgIvlanajB84JGhX3BNiWMlKbJjIq9j5eI6Z3ByiJE2/SV39kv5gr59Sxaz8LyfOUQ
	 w58FeXK/HWOZujltdXpsHDwxexhUs19cjiBmkLhIOf0CFgQrMFLZ3BDrM8GuX1f7pvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=sIWysCXm;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB2D606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB2D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=sIWysCXm
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso24583625e9.0
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 05:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798204201; x=1798809001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9tfhwkN+ohQ/ZihgosNleYIHDRHbRUD7/moAP1kScHE=;
        b=sIWysCXmaPk4WbZOJjT0TWOuDu4O9ifmyBhu6DM9lAjkgrab1gWq4uA2eogkogkHVT
         i61pRVU0mv6QFOP2QL8Wnhn6To2mnxB/gQHabjc/JDwoH264VW+nLirELKaN7UpzA6IP
         YDKTD8qTbMC+lznYnDQCz06UYn3ckIWQMEJB2R18ckqXCh6l06NJCesUSOzMDlNWdlLl
         etyUz6ftkvPt706OPvNZXHyoF79uTLPz+/e30tx4ic0/M+8xlMtG6muGczuAz6aiF83k
         b4PtvuHNWM1YUGQmED2fsB/9uA4r+wCiG/A76cAvObr0eN96HV2ALR3j+0lgQvGgyq3w
         1aKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204201; x=1798809001;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9tfhwkN+ohQ/ZihgosNleYIHDRHbRUD7/moAP1kScHE=;
        b=fur3EjdQPIW8W/gN9bbTKiEa99K74iWBYa3PfG2NoQSme4TpxpDUoI66p6gSBIks0v
         GO7LJP08mwMfEq6PJBKHGBB8nuHeDZNhW/WLl6NvraKZ48y3hypkAfVDJEk1bfxleYmh
         ly4EWvW4lqv8Qe5mvRtPH/RvxmGbT+wwEQmVrNdgeJHuRDMCSJVFeoRLpL5kFT+2mSHK
         0WtPjzoydtVRNzPl5Y36FgBJVPBoz2hzqT18eAGPtFcBn6oIj2XtiVSyF2LKZxle1Nw+
         6Gef3jUzUepH70e03Uotne8pA/YAbZJZzWkOkM9ZNTkvUZbx3FQLHqi3nmM8OWNcyJgd
         8CGg==
X-Gm-Message-State: AB4q+uFF334756HDFSJKoz6UaRaIp4Svmuv5V3zXHeCdhDAcCGNrMVdd
	ON0Zu+zCZ98zFFC5tTwgHjcOIUZFdTlEHvT6fas0lmmkTN3IUOiQyw0VGHSmMBn8V5w5VBZqOfo
	VcW9Fs/s+q3o=
X-Gm-Gg: AZFdTZffuw6XRkiEuow3NLzuOo3q9HlOfthlR96tSn+Y+6IGp039Fbc4Kss5vWerhay
	h+6GPOivv6XOq4jLKyZkabjKpdqx5DhMMq/gRt27mi5EV+K9DwX04XPNCy5i8+HjUvBt9KEVwVO
	y6XVEKFJNAfxKqg8k971EWe8b3HRn37phh+ZulS5H5YbLAy2fyQHqwIJ+RIhiKBxqMb7pwaDUtA
	Wfjmt9LpReAhstDhimDpx7sbCwTN41SSamjUaCOlxAD/SU54aoDdE2/8FGm7NxYlhG2BSgOPo9R
	WgJIQzWkHHu5SgOrlkqvYVLAsEzAqVf6GYBkgww2lpfKB7jilvLyyJDhCImcDSpwXe04YRPzg17
	pJyNby+LqNOP+xvIkymf1MEa7XJDU+3UV3rnlHMvnRSFZeDEUG23kAI5ke8t16rBmRwBp1iBQWu
	iFayG2mdpCcPo/qUv1EhgbSYYWNxo6wuQRskFK4+WAQKe6VMvqCtKbC5kV8l9HV65IL5JrfueNT
	FQsV9cts7gW07/W5IgPsnvJJO/yA6SZErYZa7LWIMny/6x9muqmJDfk8yluenyL4ldRfFS0mJr0
	U3BIB4yfcpvdDF60qjD/+L4t47dc/Mh7hkXYPHqJWkI8lJ9cLxAPclJc54sL9SaS3WDKo6OhDq7
	+u2eX7HM+JERJj+x+YT+muPcpaRFlPpHN/hO63/YXXVgP+vpUwR/Z3Jwqc3joENK0GqkajnrWCt
	/h60/FnO5uvzf+g1GqsjxknbUQM4i5ry799EqvssfDZWb3IxosQWzCBy0FHwZ8PQs=
X-Received: by 2002:a05:600c:1384:b0:4bd:d632:4302 with SMTP id 5b1f17b1804b1-4bdd6324795mr155217205e9.14.1798204200737;
        Fri, 25 Dec 2026 05:10:00 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm40807007f8f.19.2026.12.25.05.09.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 05:10:00 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	Sebastian Drazsky <sebastian@sebastiandrazsky.com>
Subject: [PATCH bpf-next 01/15] bpf: Clear the upper half after a 32-bit operation on a pointer
Date: Fri, 25 Dec 2026 14:09:35 +0100
Message-ID: <20261225130949.55536-2-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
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

With CAP_PERFMON a program can subtract two pointers. The verifier gives
the result no bounds. For a 32-bit insn it forgets too much: the cpu clears
the upper half of the register. clang -mcpu=v3 emits such an insn for a
32-bit size:

  __u32 len = data_end - data;		w1 -= w2
  if (len >= sizeof(buf))		if w1 > 63 goto ...
	return 0;
  x = buf[len];				refused, "unbounded min value"

The jump gives bounds to the lower half only, so for the verifier r1 can
still be above 2^32. Zero-extend the result.

BPF_NEG and BPF_END do not get here, check_alu_op() handles them. For a
pointer they still give an unknown 64-bit number.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 kernel/bpf/verifier.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7a..a748ab39aa 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -17571,6 +17571,16 @@ static void scalar_step_lsh(struct scalar *dst, const struct scalar *src)
 		scalar_step_reset(dst);
 }
 
+/* An op on a pointer gives an unknown number. A 32-bit op clears the upper half. */
+static void mark_ptr_op_unknown(struct bpf_reg_state *dst_reg, const struct bpf_insn *insn)
+{
+	bpf_mark_reg_unknown(dst_reg);
+	if (BPF_CLASS(insn->code) == BPF_ALU) {
+		scalar_zext32(scalar_of(dst_reg));
+		reg_bounds_sync(dst_reg);
+	}
+}
+
 /* Handles arithmetic on a pointer and a scalar: computes new min/max and var_off.
  * Caller should also handle BPF_MOV case separately.
  * If we return -EACCES, caller may want to try again treating pointer as a
@@ -17613,7 +17623,7 @@ static int adjust_ptr_min_max_vals(struct bpf_verifier_env *env, struct bpf_insn
 	if (BPF_CLASS(insn->code) != BPF_ALU64 && !to_scalar) {
 		/* 32-bit ALU ops on pointers produce (meaningless) scalars */
 		if (env->allow_ptr_leaks) {
-			bpf_mark_reg_unknown(dst_reg);
+			mark_ptr_op_unknown(dst_reg, insn);
 			return 0;
 		}
 
@@ -17677,7 +17687,7 @@ static int adjust_ptr_min_max_vals(struct bpf_verifier_env *env, struct bpf_insn
 	}
 
 	if (to_scalar) {
-		bpf_mark_reg_unknown(dst_reg);
+		mark_ptr_op_unknown(dst_reg, insn);
 		return 0;
 	}
 
@@ -18864,7 +18874,7 @@ static int adjust_reg_min_max_vals(struct bpf_verifier_env *env,
 				 * an arbitrary scalar.
 				 */
 				if (env->allow_ptr_leaks) {
-					mark_reg_unknown(env, regs, insn->dst_reg);
+					mark_ptr_op_unknown(dst_reg, insn);
 					return 0;
 				}
 				verbose(env, "R%d pointer %s pointer prohibited\n",
