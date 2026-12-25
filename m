Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204206;
	b=3/t/OWguAV4UC8InM5dUC1G2+wmk0tHnZv8z5WvWN9hmXjcGaluwQL+/7dCBN8uGPrma
	 r567QoUa1J5h6pvqPAjv/E8irKdKk2DAn7ATL6TG2N3WQ4Gl9Rvt8dfznrZMVmHxe41Zj
	 NZo9f8XH86V3fiAsOm/YjVxrrXZR4iaMJ9AaI49UqmG/e5uSROKA233zF8BokaYhUKRFs
	 0GuWMstaNpzTf0ru2Hf6+uZVuWTeqw53nz/whMSVYz07m6eOrd2zCH+ZQrtT/LIALX/vS
	 x8vO6MuMJY80NTGlbcyR/tGB1cdcS2nmpVz8T6UZNMnH6tGfgu0XU9jlGOlp3ERREzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ViHwTZK04TwHVYu/JmxdjxTkDYYbD7PiZmst/5PC7O0=;
	b=zRxFv4Nt6baOxLl36a1sVYYnow5hV0aOqn2lLUVcmoLhKB1RUy33/5E65RAofL3SMs8h
	 CTBHvuDXVOgiMK8bfgrgk2BmkoAQUfoFk4T1pIpnTiuenUmK709hLwYdumDmPK5Zetlb4
	 Jum4w2XVMcHGiTZE3fSUrrMv5YXDbUQB6pV5//eHBtD7c6sfk7E854bcfV8eIyKQ+Y5sZ
	 8CDW37YmX/qxYFY/Y3dljADzERLY7L73YnXZjsPjavdw41ItM228kyC2uISRU4GOZIxFa
	 15Dyw4WvLFOO7z3Gy6W57wmddzn1pQzrPAwUqjmkL6R3S25+h/JDwsScDplJNRNToug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=CDemSfFV;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD91606A32A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD91606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=CDemSfFV
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso359850f8f.3
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 05:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798204204; x=1798809004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ViHwTZK04TwHVYu/JmxdjxTkDYYbD7PiZmst/5PC7O0=;
        b=CDemSfFV5rKXW4Fi20LzRz/iTrVcPJagB7soJqbhRB95eYHa2BIMrrJy1VVzrDdUQE
         96kGXJ3R5+x8TNv1QdaxAhpZDR0iEDsU2QR7OSZW8oZKY22I+86BCJ8ajlCXklvaHzpS
         kSQ4Vmod/UuYQEkeiCyy1DVC+9XtOXfQREjSyujYvqFMNWxhQO48KSKPhhio/tdkglfh
         hDrBP6YB+Aep8SAef5moMRZ4RBu22vVa81bulS508BcnvZ2PGALOhZshchkq5xDwOSQh
         vQiwjs2WQmi4L5OanfV2AUiQRRyFA5jknNZhhVw076XpUJses2szK9pwMVa7qw09c1Ay
         a3kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204204; x=1798809004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ViHwTZK04TwHVYu/JmxdjxTkDYYbD7PiZmst/5PC7O0=;
        b=XUODPmHmtdIlyInPLihkQuq/MmG730clSV+ge8MYl46YEK1CuOhiZcmQVMbs+1PdMK
         O0mUC9lSY9xuQLOAQ/Phmt/fJVycfJHVKuL1HTAjYAz46o4E8Fc3Ph5D6nuJkUQBmilk
         w3VycGQOLOtdNRgB3MZGD+jKxz3o7U+UEiUfrx/RHhsYR9UC9RGsBZs2U/JgsaYFWpxb
         beu0x9TdduIJ8KdjRfZHT5BP238JTELpvry5UvwBT7qDHxQd5vS5XhiLS0NRpnc2LFUp
         kkDp3UZT9bTlWGE6Nu8zDU8FG7ftrZwvnl1mC/2iZKmkGgYmNFvm/eaTLDLa621PR62O
         5sVw==
X-Gm-Message-State: AB4q+uHYOFbpc5APHwt6HYZIGoJkT6K9Gy3nudte+AQaXkFNwKeNlnSm
	Cy4dR3bKogGONkP13wZszUQRqDdM6qmBKNS7aJYwZXXmllvJacH6e7pI20J9Gpmeg3kh48clovs
	oMWsy/eqPaOE=
X-Gm-Gg: AZFdTZcqLYcZNTtGe+LVqFS8dFG0Jn495BvHl0Odx7piqyrhSB3KI0vxMirWVOH8AcC
	rBJxMH3iwjqO4Bh1RwqH5LT0x2Lw/FB/w+PorXESltwSthUpB8ZVeKMKWk7yox5EmjdulqObxQx
	o8VTbeHMPhlGTXO/YySC2SaI5mo0wn+rqxgPAA3qUPx5GaeT1gI26FJm6gr237b5Qrd4BSn70+v
	fHJzZZv6Y9ZvyukrEkjIgeBZ/5hRwwMMKLpTHxahdHzx2w6slWz462EuFOqDf6JHV8fyGMfvS22
	Q/waeUHQ9MEoNHLbBsp8fWQFiBDk+wejKYAMkDWMvs3o5Z1Rrgg9OfGNlyT+VFBjQJemh0XepHr
	QPnWHoGFwu6yksTz+nZL9wGxo8/p2Pmp8c7EmZ/arrfK9elkugBUGc0b2d9Kj0nxRA//RneW6VD
	WdI2faixkVv/Qw5N34OPNn6ZV8bVj0DB0HjSlSiE61gGVfOEcuw7LCNrk1iH0el/v3rn5v3/92c
	o8C/FSslXUuJyHWLYEKgC2nOAvpXVP3lpPjRkwlGSA1KUYNBz1NtTdsEdRB2DZcIr4Zmh31tR5m
	a7nnuQ3aj02S1b+9R9G4zrkoYEd6s7LnG2iJFwT9sc4ztv0+/T8WWcyhBdGpn3eDaMcTfOU8y9C
	8hVKEKEA6ViuH08KmC3frX/TXKn3R2BtIq9MD38VDPwIvnz9SvwPOYPDeG9qPQ4mMGH9noKBlKt
	uCnYaRUHM7CtElEwDWRlmvv8KDOybCiNZMsAVA3baQT5e6p9hkY1+PJBgOwlvFgvKSHydhYFlJU
	QsiIDYb0z4V
X-Received: by 2002:a05:6000:2681:b0:4ef:dbab:1696 with SMTP id ffacd0b85a97d-4effe8c38c1mr20197052f8f.18.1798204204074;
        Fri, 25 Dec 2026 05:10:04 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm40807007f8f.19.2026.12.25.05.10.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 05:10:03 -0800 (PST)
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
Subject: [PATCH bpf-next 02/15] bpf: Let "p < data_end" prove one byte
Date: Fri, 25 Dec 2026 14:09:36 +0100
Message-ID: <20261225130949.55536-3-sebastian@sebastiandrazsky.com>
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

This is refused, although the byte is in the packet:

  p = data;
  if (p >= data_end)
	return 0;
  x = *(u8 *)p;

find_good_pkt_pointers() returns early if the largest offset is 0 and the
range is open on the right. When that was added, an open range counted one
byte less than the offset, so there was nothing to mark. Since commit
2fa7d94afc1a ("bpf: Fix the off-by-two error in range markings") it counts
one byte more. The same test at offset 1 gives two bytes. Remove the early
return. A compare of data_meta with data gets its byte in the same way.

With -mcpu=v3 clang uses a 32-bit jump here, the next patch is for that.

Two selftests read this byte and had to fail. Read the next byte there.

The cost: a loop "for (p = data; p < data_end; p++)" is not refused at its
first access any more. Without a bound for the packet the verifier follows
it until a limit (1.3 million insns), as it does today with a step of
8 bytes.

No program is accepted by mistake today, so this is not for stable.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 kernel/bpf/verifier.c                                         | 4 ----
 .../selftests/bpf/progs/verifier_direct_packet_access.c       | 4 ++--
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index a748ab39aa..410131e5ee 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -19293,10 +19293,6 @@ static void find_good_pkt_pointers(struct bpf_verifier_state *vstate,
 	struct bpf_reg_state *reg;
 	int new_range;
 
-	if (reg_umax(dst_reg) == 0 && range_right_open)
-		/* This doesn't give us any range */
-		return;
-
 	if (reg_umax(dst_reg) > MAX_PACKET_OFF)
 		/* Risk of overflow.  For instance, ptr + (1<<63) may be less
 		 * than pkt_end, but that's because it's also less than pkt.
diff --git a/tools/testing/selftests/bpf/progs/verifier_direct_packet_access.c b/tools/testing/selftests/bpf/progs/verifier_direct_packet_access.c
index bcc2630e02..08a930946f 100644
--- a/tools/testing/selftests/bpf/progs/verifier_direct_packet_access.c
+++ b/tools/testing/selftests/bpf/progs/verifier_direct_packet_access.c
@@ -881,7 +881,7 @@ l0_%=:	/* r9 has AT_PKT_END (pkt + 256 >= pkt_end) */	\
 	if r9 < r8 goto l1_%=;				\
 	r0 = 0;						\
 	exit;						\
-l1_%=:	r0 = *(u8*)(r9 + 0);				\
+l1_%=:	r0 = *(u8*)(r9 + 1);				\
 	r0 = 0;						\
 	exit;						\
 "	:
@@ -911,7 +911,7 @@ l0_%=:	/* r9 has AT_PKT_END (pkt + 256 >= pkt_end) */	\
 	if r9 < r8 goto l1_%=;				\
 	r0 = 0;						\
 	exit;						\
-l1_%=:	r0 = *(u8*)(r9 + 0);				\
+l1_%=:	r0 = *(u8*)(r9 + 1);				\
 	r0 = 0;						\
 	exit;						\
 "	:
