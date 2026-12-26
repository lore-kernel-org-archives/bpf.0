Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291297;
	b=Ev9lkLeIow8OfbwC5Bu4B90s+oJW1dSjAxq74RjsrMQuOA+GWtFpgwgrrEJhfbmB9liz
	 r4PQxRHctATD5q8pGdE6tLzhvLt7LkzUCE9Zgp9bwjST6V4Zfofu2OewFD3sxHHQxFy/r
	 96D8pfNDkXVS+uIFbBoEoLuK2h5PEWGnenP1y/0E9KCTtUDuAr/GqEMpHsAHXaGjQTU0O
	 UDtEcoNfCTL8xsm19GcQzYaNSOabsc/TgzU2J2mIqiT/Hdr+yx5WdvZETMJTtZ8LmVkZf
	 HUhCGit3C07V6hoW6b4jLRdGl7H4u4bC/6OHBF3FvWsoPz6u/Ye0dFjogrM9ylUdzfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9tfhwkN+ohQ/ZihgosNleYIHDRHbRUD7/moAP1kScHE=;
	b=D6Hl0Sa08DP0ZpzEmKJYJGUYpusQ5aQ0VPSgYhPogmnKYcplpUbPW1Fio9v5rVdT3LIC
	 sAMQUF/JT+iEt7PRH5QKOeJve4k6OR+F+I9WgDVy+N8q3aXXspyMZDsmVJ3jCJ8GK5V/f
	 dck20E10xYQcizrkx7IIUN9wb66erKVih8gKIIlC1vSDSSQ3fj6hwYq/kk/tgywwO4MGn
	 feXnUOUkdfbRdYPaKEjZDm4TV4rA286+MDDD54xOxEhMD+Wx2VFqKA36EfL3CLtY+Xsp/
	 mamsLz1mKtLVd1dvacPUJieWS4BTa75ZpQeFqPDil/zYXE6o7IlO8inmJGp57fnqxVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=qdqckr7e;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2503F606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2503F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=qdqckr7e
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so23866075e9.3
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 05:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798291295; x=1798896095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9tfhwkN+ohQ/ZihgosNleYIHDRHbRUD7/moAP1kScHE=;
        b=qdqckr7efFkFrWCNYNHOfgv3guQ/z9vBdx1N3Otq78xboWVHU8JMyqThr3cL1dmtuD
         k6r1ha4FwVm+hA5jOJ2P8h+azVirLsTck4OWgqykikCJ9Bp0MSivMVoc2FuCMhDur1Wp
         evIfhAC/tZPcNa9/7c+6COlWCEQVBCeQBTGUid/5+KW4Ss8JdwjMzktWw352IMuHmRru
         O/1hxpEnN5AsB0YATL6Jmc7D+u953ssW2V6yLUTWtq3xF/ESitldGqe7rKpJfZuKnT0H
         lD3/4WKMOsCe54AvkdoQZkhsSQcJ5rYWLdgpLfycyQ1AKkkzGsJZgG4hjVPaop8lwQBd
         8dTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291295; x=1798896095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9tfhwkN+ohQ/ZihgosNleYIHDRHbRUD7/moAP1kScHE=;
        b=oReo4Vms3dWV0hbusG9f+4vUn//IW3oghfYAYdWghc80yY1bo0JGY9uPSt2Rhi+4Zc
         YdkjzEyIM30WS0WTrLASv/LVC33JeRO6uS3qt+vPsX0cw7snN8DRhZ6FMzqBZA3BcAqP
         vtf7RycaHgaHbdezW62Iqj7D4nRGp5JWetSLQz1TpU9A65+jrcv+8xfvFagM8yPngGwC
         62gb7Ksgnnq9xAI+BUsIaflpmts1GG/Pa3RaUZVVJ7ybU3QV/As1k8Uc9EXXO3atya8v
         +F2lXkv1klFlfdrgXTNfkYJ9PpCNUuEOQ1g60lqW9xbGqmAOVM1AzHoKa73MsP2fsJ8F
         1QdA==
X-Gm-Message-State: AB4q+uFfjpSUl00X8/16FX4JYYWNa9eI+S5K7C+HzOeey6ggPJO6Waci
	VtNWNdkZPAr71mSw4FsL/ZLJHhrIpRlyhu4BeeM30OO6N8uT4yJ/12FgvZS8+faWAch6vH+XNbn
	R1SZnjMRJHyM=
X-Gm-Gg: AZFdTZcuO8DR0/Uz9TI72JwvMacuebA6vAypLYgWYlFDm0hx/bSyfXquC4fl8LrDgDh
	4MOZTdvPYTaZPw5sRey4nuO73ab8dkm6gd+BiAG9zRP0jm/rBJvQ4HRrIjhErpL7SMOxvcTuMsY
	q1JDcUyiuS4LgbJA0gvCOTX57bbxDACRp3Uao8hphWd42TvUYkkblYamN/5CjiDN45uIurUottZ
	odElllVRjH8pNJD/VFnay/XXgCnagiL5Gf9O3zBYvw+I4BTVMlp8Nn2AyuRXtPl/2JUdCPkjdP5
	BmGkvxvnbIx8m6Y3fvfxJ9bf3+u8r5ElDy+c9Tvt7ENInGVPThXWbRmlfN9JMEplD8OVRA8tvTc
	HT6CyWEatcZDEW0RqClTsbJRgxE/HMRqEwhKA4xfEpZSPLRd63phsvN0c6g0bPyOvHy/qmQlkDu
	lFhgTlGsHlE1lfD/zQ1I65d8EwKPxb4xGgfL11Pli/PsPPXl30rCsi8uB0KwD7y24H5iLYNlgzP
	xUkr0egEc9FDrBqoNFff14PG7vWeSTVdIiAU0l7TUaG1YWAYanhFCgGvv54uLgy3MMzAQFnY9mY
	xIzvlojgmdQS8WhHvjd3rv+x+ZajS1ChaY4TUV759TQBV5U8YjV1MT7WA6bfDGI9dKLFKTUjHbW
	jnsiP/fMzr8oBiR7r6EKClyNA3sSybRsXDBehNFVMfBlw6AFCH81BX/Pf6ZWMYHRcZngseASEyY
	vUVIA1iAl6Pb/7gvLu5n6yf50W0sYcP6Nx3mYIpYPJLKXDMrpW626krRbrV79ajdCX2xFTfl7lN
	N3ZKT8bJ9+8cpEBzqZXAZ5iVygLxEyrO687nDm+tQOa+YXL
X-Received: by 2002:a05:600c:3e85:b0:4bd:803c:837 with SMTP id 5b1f17b1804b1-4bdcf8cc201mr241126855e9.17.1798291295467;
        Sat, 26 Dec 2026 05:21:35 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm399397625e9.4.2026.12.26.05.21.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 05:21:35 -0800 (PST)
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
Subject: [PATCH bpf-next v2 01/15] bpf: Clear the upper half after a 32-bit operation on a pointer
Date: Sat, 26 Dec 2026 14:21:12 +0100
Message-ID: <20261226132126.95296-2-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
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
