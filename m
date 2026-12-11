Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968242;
	b=SmgLqvLPCrfOKwoidapH5/3U+5iWxII3DW42Iqv3v0g50gzHT0A1BhOpCneJ9YPBop/4
	 FECu3Na0p8OwMjppJuBWkIqhCBOejxiB9mvGsX7twU0k8LZaYo1FY+TrxMNzGdvJ/Pnzq
	 nCPa2MSfwOahuhSO4z4BuF+etqalYYxD2askA+Lzgzhlaej2IZzeyxcmosYg08kYij8CY
	 p/fBq/4cYFnIlMdpxIqP6nyu51IryiAMY+d7dDAjQ/VPzdWCxKc6mqiNYlrY07ju+p16d
	 KWCi135AG0fWII6LV6lIwluAS+QTjpLQU3mDnuh3ab8wsV38c+QLWlv5sxaD9w2nWKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=3Oz3PjcYaF9+vXOUuwL/gpOBS7I32eVHO58w3xAfnBc=;
	b=aUNfx0z2XKaIDkCZB+R9lUzmvL8+7g7ONMTaPaPEwsHYqko+1VCk/oYMnto8vFBfWg3F
	 0UV3DAz1S1fRkOmesqk4j0lLYuVznBSZJvfIV40+S5OeW+h7RmKEwKSSuXx2Cp4ZhnW8M
	 TKg3TBoyoTpP8EDLIr3ZuFBQgmTKt5rKFuCsy5YaB+WqSW0DTKNPk0Td1JwG0G/HnlK8J
	 Wo5JPMEIKN4ChnbPKRffAUmpdnwMKs/t85+up9OgUVvGChQ4H8eWMCLeRLXTGvdzLI2HS
	 ZfIRTP0mGYAh1ob+hY0MCCN1A6QevSESCuzlY5iBe/y/DLFDDGapghMphbtXmeQYu1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rJYImlof;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D994F606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 05:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D994F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rJYImlof
Received: by mail-oo2-f6.google.com with SMTP id 006d021491bc7-6ddeba3e85dso90399eaf.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 21:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968241; x=1797573041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Oz3PjcYaF9+vXOUuwL/gpOBS7I32eVHO58w3xAfnBc=;
        b=rJYImlofgCeIAT7Jtuh/OuVFBRe1m/pgWqMGowTpPfs2cfsofV2RUgJCEASZa5xQSi
         4Cr0GL62SsiaxHvDuXQaak187X5qN5XPEd4cIweJL5vBZmAUIWdvAvKYuJFVFxWt1rRg
         BQDFHEswo0VgTIqaugUGn67VQX6fTFreXZHkXmsZRsA3wDVbQ76cCbYzbvXbvcH3zNjs
         AFb94s2tRkQ+Uqf9rA4qhqvKJ+l3HP1nJKyB7+04zCMO4vPoJM8hKTT5lCtDTktZeANo
         15lwXfgvXmZ2784D1c0kstTGkmQXdQ7Zp+Umk0C2mpSTOd2KdaWve+LvJPWNQu1RGBsD
         ZkPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968241; x=1797573041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Oz3PjcYaF9+vXOUuwL/gpOBS7I32eVHO58w3xAfnBc=;
        b=HAMQBmIJ3lT8/sQ/CYoVXo5UNUsOPEfC6CLuMkDEE1Q7S1Y6LUy12xnV2/6GnCOQ4S
         iuVlkIZ/YFaQp3zyyH5+/6nO2hZchUBIQSZhh/gvyZ6Ly5iyLXXAZQ0nmnnKNqko0Ez+
         /1yneO+X6cQWzkukDLRQhzvH7cjf7qDZdvhJNolKhm5SxapcohnGHJmSigF4lIwMpa7+
         lePoX8VogYImqjbfNpfh4joj2oTrsMYyfA4uGWmx28Z0ArP54qQ1NAVbZdgEc+wR1OtO
         WhmDyz8KxzH921cgvftEjH2fr4H8OXXDhs8Cfja55OafnCtqdK+kpUXvAIlkRqYajfVf
         aVWQ==
X-Gm-Message-State: APuU4Z/RcdBkPqLS5B/OsqlEGvMEkhrBtMICrgXfOIbOkiwg9YdRtnzy
	AlxIA5KmHgAIiAySlBpXLn1neMUKAXw5fLSWn4Xn7eft1xYMwvOq8uBhyoVpY+TdpuE=
X-Gm-Gg: AZFdTZeI/3FGafjrrkkLkAwY5nwgSjU6MfF+vqJ0jNBXhkXf0t21vKq02a7aJYseFZI
	SLXAc/YOlmuvhc4Z7f/vZPk4CEpncpwzX6R9YbeNxM3YqAP2bPjt4863Im1YCxvodtM2Sg8z/kN
	leJ+CKGPpMMAzBgzbpIfbatZn4nT6Sy2dIgT5znf/CpiWb92E0x8E1u8IrxtldV4Kgqt81F94PP
	Ybb1PV2tS+QtjtEzacHfvp4CCTORPw8Dq9V8UOV3D9b5QIypVDzON6wQZRVRST8Rjdt1O0MqMY5
	fhiqFYF1EUBufokLvIG5buCatDJReCMIqzTvwzG8+lZyn8X8AQGKRUhLBU4mPTWFl+uvaOvl7yr
	1cdpsiCROJePjRD3PrM8J1u39XO6B2JDdf9OKuWyghKxswJ5t2LBjGrZGwwRYuWV+NiHIaQOg3V
	icoed+rOHUrskJPZR5g8YOEs+7/RGwvnhE9ihxp27/04ywvWGsGyZ2VdFbp0F5B2AjEk4jYiO97
	kjGYRCLM6LuLvGyICRhjyG9hplWxyIXW4B0Uo88yWJDpRvaKB0fEjQu6kkM85EWvwQluf2Ih9uJ
	pPZWZs3rVxb74npizQ1GhDiMRsiASv3MmZ9ROo6wwZWr4XrVd878Hy65ewmKFR9jNljviJNsqXk
	lvtXT7rlE7KtSbDK4EEGUlmpEtqs3mEU2hE4Q
X-Received: by 2002:a05:6820:a704:10b0:71c:4d05:aa51 with SMTP id 006d021491bc7-71c4d05c517mr702650eaf.35.1796968240812;
        Thu, 10 Dec 2026 21:50:40 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:55::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d0f995sm596837a34.12.2026.12.10.21.50.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:50:39 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Sashiko <sashiko-bot@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 03/12] bpf: Let a landing pad read R0 after a void global subprog unwinds
Date: Fri, 11 Dec 2026 06:50:18 +0100
Message-ID: <521fbb0d8c988b5406493dfdeb6bfeef9ee6cc89.1796968068.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796968068.git.memxor@gmail.com>
References: <cover.1796968068.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2197; h=from:subject:message-id; bh=6gqAkv5G+xCFve6Qr/oWrdaQi8N8ppdVNi0b/NqMdOA=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVu6r5Vvt5Lzu0Zm540C5gcXfvL+GCxWbR+89e6JFQXu7B61 jx93lLIwiHExyIopspT838dkfKLyd6DtMm6YOaxMIEMYuDgFYCJMngz/A16buxtw5G0QYefmddyp/C p5Q3S2UXuWONel4MDPOYs5GBn2BVo6lzfe/K/VWG18x2brawn36fvfMVvvahQIOfE/T4ATAA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A landing pad of the program cannot read R0 when a void global subprog
left with unwind_exit, unless the program calls bpf_throw():

    void g(void)              main:
      r0 = 5                    call g
      unwind_exit               unwind_goto pad
                                r0 = 0
                                exit
                           pad: r0 += 10
                                exit

    4: (07) r0 += 10
    R0 !read_ok

The same happens when a static function without an unwind_goto is
between the two, because the landing pad that the verifier adds there
passes R0 on.

R0 is a number at that point. unwind_exit of a global subprog is checked
for it, also in a function that returns void, and
Documentation/bpf/verifier.rst says that the callers of a global
function see a number. But check_func_call() marks R0 as one in the
state that it pushes for the unwinding only if the program has
bpf_throw(). In any other program R0 stays uninitialized after the call
of a void function.

Mark R0 as an unknown number in every program. The state that is pushed
for a cancellation gets the mark too, which changes nothing: without
bpf_throw() the pad after the call sets R0 itself.

Fixes: e935c59c3ff1 ("bpf: Let landing pads pass on the value of unwind_exit")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/verifier.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index fc5015bbf18f..cbaae1a444c0 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -12706,9 +12706,7 @@ static int check_func_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 				return PTR_ERR(branch);
 			branch->unwound = bpf_unwound_mark(kernel, false);
 			/* R0 has the value of the unwinding, also after a void function. */
-			if (env->has_throw)
-				mark_reg_unknown(env, branch->frame[branch->curframe]->regs,
-						 BPF_REG_0);
+			mark_reg_unknown(env, branch->frame[branch->curframe]->regs, BPF_REG_0);
 		}
 
 		/* continue with next insn after call */
-- 
2.53.1-Meta

