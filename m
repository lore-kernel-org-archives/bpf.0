Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291300;
	b=I7AQx68x8J8I5G5BkS6jleMDIqipqdGVliKf7r6g1XZBdDu6WXRFhyP2mrnJ/G1gfHgu
	 kidIUjkYv6VwnnBe6NqYD+1S2/MDoj0JwYUrqFfABA+HKyLI9KI+NGTxbRhvnFdgbX9ML
	 P6AOK9HQh17NmNvVtSbaXf6768N6W24lRKUo0N2noh7vfpxiUQLzOrDWkRrSpBCJJYaWj
	 1e1OExpd4LCWLEuxcGa8qa6zyain8oIOnvcDM9B4EMY+G0qZgziXJa07kwKfq23M1FbBY
	 m5W/oQv83QhervMwH82yE6KkWXDLXaEJ4cPRVRWFqGuLnMJww3l6p6uTapItkAVMCXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ViHwTZK04TwHVYu/JmxdjxTkDYYbD7PiZmst/5PC7O0=;
	b=1IY7SSVWm6m10gXr6/k1SQ1Hsuzco/t4ITcnqZSSpzX+2XDQTTCUF7HPrgQzJ6lkby1W
	 YBBy+7ONKSDJMZteQrYmkA/11P8OA/irYcNW3jTMiO8plb5f1m+kfXxvKLuHWGwD+csXC
	 gciFmmge/v8e5qjWbKBjpxyUzOMDem97/d7W6UcK6fdLTkxpnFnyvKaLUPSTi4x0gCbt9
	 1Ylpj+hjrEu39oM2fl51NT3t8uxLXki0tpUu6VkMh7MDp92aAGXj7p3D8vWU/PAQZPeJ1
	 mS2nobyGWCDLJdP8Vy/ArMI8PgGeSG3Ir9CMIFosYA8PcLBEwxzDFrC7EOXH9bWWtew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=E1PsJ54T;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB608606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB608606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=E1PsJ54T
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so36965485e9.1
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 05:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798291298; x=1798896098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ViHwTZK04TwHVYu/JmxdjxTkDYYbD7PiZmst/5PC7O0=;
        b=E1PsJ54TskkipWn/bQk2aifW646mH+RaONkuW1ia39YOjmhxciRj9b6ST61wUbTlPb
         jP9TQRuUSnOWP8PG8hchN7XU/oYygwc87DGoPyfjVlmINonJynLJxiQuCB+2jGhLLtaA
         zsNPjNWlsl3YAPKmeoNKObBtNmh60nXsiOpJWSqOU54RRpX+isRGfeHpcQlRjVSPZYZt
         MYK8YxOlaH29u7aNMaAOK2+WJ2t+Xpk9DcFpXIeY+E50DfxsWP2GJX4l5VejW98pZF1p
         MLAocWAv7W43oYzZDaMvv9czJP8o3Fzo4Yf8B8/VlV7CyB8DvHbHGNrJ6JPW0p7+qGCP
         HIMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291298; x=1798896098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ViHwTZK04TwHVYu/JmxdjxTkDYYbD7PiZmst/5PC7O0=;
        b=H0HMMic5iFbL+3dORaDyhWMKKKnIdHrO19vV16W1p2I9r4HFupsYqNSmnGuogRS6Lk
         GVMjeZo0qZ4i+W0pYD99HA1E9+dsCfjNZ/cnC7WkU7gcopwG7aXO1uscE5zo48x2sXiB
         Nh7wCflMkcvNx5qUizO8XwrgZ9vi18k70wm0y2qQjXwqweAnPIksB+saCW1mbMPMko+e
         BV5WlHCnc0ojsKCvbLFmB2HHiji6qy5BnlR2XMv/0fRW6kvPm5aoPYB6GUGL7hUIlGe0
         NZ6HrrU5eGdHjh40AodPBvi8VI7ks3lvQLjdjtbRbOLVgjfprqafgY69Rnn6BFaND+yQ
         5v2w==
X-Gm-Message-State: AB4q+uGiZiRuhn5N9iyg9dmnWAu6JnZiOMV8X2hvh0aHBOObhh2LpUHb
	wijR7D2C9PbHF+w5KgMadKdjKD9BC8K+LadoIA/gfXa8tfjT5NDJx8ee+ONzXoHjFy/LTcIaEDJ
	xJsd3Qpc0hZM=
X-Gm-Gg: AZFdTZe0kWqqx7T7bKJeD5TncEAHxQaVYO0EaU2dn3Ykq5y/UOr60dySD/pRNQ/eIu7
	1BVn1ia/EntL97qkb6Z2b64lPr/OzwibQP8/bKv2LwpxuPZM/Wji2vpZDpb3IKEsTrB9DiKBFM/
	8FtYaD5dzd8c/25jSLnGSyfbNaFX65rDjmziAvAepZ+vdcoucXURrCOxxHQh0ySOwss44/hPHRv
	zYqa/DHFfuRRghkvKD+GTqOIu1Ixm7KXuSKZaEkVJ8vIpEqvvlSYte25g3VgpMWq2AMWA1wmo+J
	VO1AB1owOuMNUKmMYKyA2jnSTgUzJFe22OUet4Eht1g8bKYuu6b+R7Q8j9HLM3i68XKAt6ueQH4
	Yf7QCVfa9vvJtD7A107uFH/616sca4zZPJ/lC7IHiKXqDzCnPENQer/Tabjc0+o+x8LD0FIzPld
	r7QIWRWRk5HjQMVYoFPtrEegbW8oALWa+DYMis2TFKvx5ElmP8wjyQY5u5A47cxuzsJHKhihK5h
	1K0MxVvtDPczu9I364GiraFGnfh26A1U90fH/OZIG2vPmgqBauwtkEiYVzpMzZ8ZZVwHN4jsRx+
	6G9GMkIDbIw5k4Qw0MwwOi/G4lgkkIRC9Qh1mcZLi0Qk5xD4xSySIZ98DBdDp/DNz31pjRXLFdo
	rfS1O45h0em9hTfUvxOz7fP9hJ0o11RnBbV4qh/oEafzCmans5LCozM1rt+LwLbyjocneO4OBc9
	OoKIDo4CQiPvR5rwIjnSQ170/wBGW+qvVwfqpE3DcAShCbMhhWozN4tDby1bIa60GOPsSmlyUgk
	i/b4OjVGf5ffDj0+zAdL04ic2bplQvc7X6iS5yghYc9UXwc
X-Received: by 2002:a05:600d:8492:b0:4bd:8348:62c1 with SMTP id 5b1f17b1804b1-4bdcf8b5ac0mr168514765e9.15.1798291298066;
        Sat, 26 Dec 2026 05:21:38 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm399397625e9.4.2026.12.26.05.21.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 05:21:36 -0800 (PST)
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
Subject: [PATCH bpf-next v2 02/15] bpf: Let "p < data_end" prove one byte
Date: Sat, 26 Dec 2026 14:21:13 +0100
Message-ID: <20261226132126.95296-3-sebastian@sebastiandrazsky.com>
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
