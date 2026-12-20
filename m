Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795545;
	b=EoGptu7YA/UPP9zYk9cGJsvmIDh5nMgCES4AfmzoxPKXVLlq2jbjQqop9el5wruZp6mk
	 8qPqR3t9vzSMJ6oElhIZOf0GtXQXN64vn8eBv3FScK3AmgnL4zjPOdw+PmV6iBt/2Vax/
	 d0Go9Zx5Jt4kc5s/n39c8G9NnH+r5Y0ws3EziN4etF5otgU/Vx/Ic0fEDUNi/wtKI3+yl
	 S4nAI7eH74ebTF+0zWIqDnIvC2+aDmxb2DMsl7BJVtXfdUDQpGIGdSIxvlrSD/jlcer06
	 X7KSVTO3oi+IY115qLj+/SkoTJRbdfvwq363BvXOVe5CQ0/JWSssNZ/yScLCHYY0ahw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q4GSrTaOX3A6kIAYQTCEERa+ZPKWhPfbQW38SuxJjYo=;
	b=5eY7zlS5eWpUFiKcfGXJZpqXAbojVd8EGZMidkvAWxLMmglgR6iH4+e9Bd9q0iZyIdvc
	 xKznmLs7SA93FZrzP6m6f+kosopR0vpOitA7NlZDfUqypXmtIfslyfFe8hFHK+qfnnrpZ
	 jePBfpMF/W/67mc3jDP159zNBV6S7DY1WZ74AjpjPa858cuUc1sd6safVXWhZ2txbF1kE
	 1NqHgqkoL1M5UrSC3mQ+11kqKiLU/a0iQFUZAj326SBerdh0WCUOnAm08Oxi4cGrrR3aw
	 fRloOC9QySZH6pj0TFkPhil5i7J+zUAoUq3dbrBTgiUP+Jx+a6GaxkQ1IighSSR+IKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PaiAc9ws;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FDD606A339
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 19:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9FDD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PaiAc9ws
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1522126a91.0
        for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 11:39:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795544; x=1798400344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q4GSrTaOX3A6kIAYQTCEERa+ZPKWhPfbQW38SuxJjYo=;
        b=PaiAc9wsok0dRqNdSjcRMeEe/NM/oO3y1uN2bmuE/YsaoTd7qMIB/UdvGHXs5sDb3t
         2w6pFyLieDB5oHoWRw/3OPFulg4Mi5Lh1IKh6yqWWKyPF0dHCW510D/nilvjYkhxTKtg
         Yp0norjVKcxwR5/TU6m8PiZFzugBVOW0pLwPjupHl27B0EtS/5ukJejndGNS2dSU1Omz
         ghs71tLdP27WswVAm6nmJU1bOFMC10pIfldBpnT5i4f4loE9ozK6SONaljbXdqeqnh4L
         lx4klGb0TrcjXONK9o83HNJ5JZOoRga3LDAjtHlbPBEYw0x4gdlBOKR5VlmXwbrEN8ji
         skDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795544; x=1798400344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q4GSrTaOX3A6kIAYQTCEERa+ZPKWhPfbQW38SuxJjYo=;
        b=gu64vyJ+gAIfmAV/FIrMzAYXwurDGe0O7rSB3N30LSkF50JipwI7Z5/P1h+uhMi80I
         iK/B8TvGsoaOGS5+4+ufWZsI6Ouvbdd/NhMAusIlFvA7xUMFtVlmnHa5bY7D+rqggPkc
         cxkYivdFdyK+O9aCf3Bxvg7p5y0fGjq7zmkqC/rsmTh9GcY1LLISssX2wIoBcX9WOveq
         1cXAmDMQQeE4sTo3UTppJy56TJynpwt+b1TfWcpCzLSVD/TBB4Q5igbJwDitDJezWbNt
         MWOIv29xD3Fc/DiNp9oo1oqO33McfET2+iBkMGCUMCWMGeK9dvvy9lCRxiiEp0ulCjZf
         Gg9A==
X-Gm-Message-State: AB4q+uHs1eUB260dLGniX9bgL/UYr+S6kVV9H2DdCcpT2SSIIq5Up+tc
	0d/mLZdeL0iygB33YT5jI1AFetXM3EbamnyhE+xYbamWQrr7EPMGJAU5hsLqjq1o
X-Gm-Gg: AZFdTZcv3beGvGeX9PJNhTbFwnQfr7uJ1OhapCBR16eOgVh2CSNL94QJL+BVluzTuU5
	cQgznBrzsxyF9wUrCvYI0or9h1UHTcURodmOnlOc1qvMK4jk+G9vtDSnI5WwCjkGPTQkFb98hjN
	fxFPvf0+ryjTMyvol03rfnrhEdibrDGJvWK2IabrWnCOVE1ovgoafX9Y9phRAW+WLACX0oNBWU7
	XZ16MDXoHoLWltsLNwuYDNDcc8Blx/77+T/GgTYQXO6yKLEdZXsFgQ+0m/DKBuvmKoX+Zun+hZM
	4mnwyYarcpJzcOPV3ocnLRB1bg2jgMtqPkP/wSIGVRdLuOPdWnCD9VNCnzx9pI5oSNpQ082PE+B
	4gXJi7pH8LYQWOi6te48odTPGy/BCw7t4ngDbDEonyJiqjt+FElIP+Ro9vel+MFHrj3lL4n5frK
	lpB0ijths3CqK2s1YG9PikuVENSgxIuUwVvWGod/8ZUTJgENuFKttm8PlT2TJntnim+xjrLMNJA
	C/rH3kE12BhjaI4fDpG/jFRfy5HzLEKz5D4aX3p1H9ngFBp8mze7id05ti+jgFT1JumU10E9pev
	1D7MzDdXHjpmuwyF0/qbY7SPe8CInwFnveqRrWAy3qxQQ3t1W1MwT42b1cgf5VAy2g+H64ei0UP
	ipu2lOVproUI+X2GTmiR+aLzV4ioeKMIdX5E6rRUXADoZp8sQVuH8WuAB8mA=
X-Received: by 2002:a17:90b:2d8e:b0:3b7:e592:979a with SMTP id 98e67ed59e1d1-3b9b38914famr3333176a91.8.1797795544006;
        Sun, 20 Dec 2026 11:39:04 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm7880637a91.6.2026.12.20.11.39.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:39:03 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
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
	john.fastabend@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next v3 2/2] selftests/bpf: Test narrow reads from inside an 8-byte scalar spill
Date: Sun, 20 Dec 2026 11:38:45 -0800
Message-ID: <20261220193845.4016153-3-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220193845.4016153-1-priya13swarn@gmail.com>
References: <20261220193845.4016153-1-priya13swarn@gmail.com>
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

Three tests: the high u32 of a constant spill whose low half is dead
(the case of the bpf_loop() callback in the previous patch), and the
third byte of a spilled range, which is accepted when it bounds an offset
into a two-byte buffer and rejected when it does not.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 .../selftests/bpf/progs/verifier_spill_fill.c | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
index 5f185ba1a41..87bfd96cc63 100644
--- a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
+++ b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
@@ -1512,6 +1512,77 @@ __naked void fill_32_bits_spill_16_bits_bad(void)
 }
 #endif
 
+/* struct { u32 off, len; } c = { 7, 1 }; c.off is dead after the jump */
+SEC("raw_tp")
+__success
+__naked void fill_2nd_u32_of_const(void)
+{
+	asm volatile (
+	"call %[bpf_ktime_get_ns];"
+	"r0 = 0x100000007 ll;"
+	"r0 = le64 r0;"
+	"*(u64 *)(r10 - 8) = r0;"
+	"goto +0;"
+	"r7 = *(u32 *)(r10 - 4);"
+	"r7 = le32 r7;"
+	/* r7 is an offset into two bytes */
+	"r1 = %[two_byte_buf] ll;"
+	"r1 += r7;"
+	"r0 = *(u8 *)(r1 + 0);"
+	"r0 = 0;"
+	"exit;"
+	:
+	: __imm(bpf_ktime_get_ns),
+	  __imm_addr(two_byte_buf)
+	: __clobber_all);
+}
+
+/* The third byte of a spill of 0 .. 0x1ffff is 0 or 1 */
+SEC("raw_tp")
+__success
+__naked void fill_3rd_byte_of_range(void)
+{
+	asm volatile (
+	"call %[bpf_ktime_get_ns];"
+	"r0 &= 0x1ffff;"
+	"r0 = le64 r0;"
+	"*(u64 *)(r10 - 8) = r0;"
+	"r7 = *(u8 *)(r10 - 6);"
+	/* r7 is an offset into two bytes */
+	"r1 = %[two_byte_buf] ll;"
+	"r1 += r7;"
+	"r0 = *(u8 *)(r1 + 0);"
+	"r0 = 0;"
+	"exit;"
+	:
+	: __imm(bpf_ktime_get_ns),
+	  __imm_addr(two_byte_buf)
+	: __clobber_all);
+}
+
+/* The third byte of a spill of 0 .. 0x2ffff can be 2 */
+SEC("raw_tp")
+__failure __msg("access may be outside object bounds")
+__naked void fill_3rd_byte_of_range_bad(void)
+{
+	asm volatile (
+	"call %[bpf_ktime_get_ns];"
+	"r0 &= 0x2ffff;"
+	"r0 = le64 r0;"
+	"*(u64 *)(r10 - 8) = r0;"
+	"r7 = *(u8 *)(r10 - 6);"
+	/* r7 is an offset into two bytes */
+	"r1 = %[two_byte_buf] ll;"
+	"r1 += r7;"
+	"r0 = *(u8 *)(r1 + 0);"
+	"r0 = 0;"
+	"exit;"
+	:
+	: __imm(bpf_ktime_get_ns),
+	  __imm_addr(two_byte_buf)
+	: __clobber_all);
+}
+
 /* check valid spill/fill, ptr to tp buffer */
 SEC("raw_tracepoint.w")
 __success
-- 
2.53.0

