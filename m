Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445396;
	b=WlkdSV+oBSPP5p2VvMg5060LQLnbPAm6pXwLmIC+rYf48aC5cFUxICjF7dUjDNkO9o5r
	 wNIGGneNEf+r9YTPE1cvr930pepzKpiX5jRQ/VT6hejk3Nr03NR0drEDyUmrbeKG6vzqr
	 v18/z1dUh0TMd6IKeBBJ3F9nVDyK/3dmTgZYJxEqiemFxYVh+n8wp449EI734AvewxghA
	 aCUeeSEd9hkR+kZe3N0E/BThGW+dHA9y0IiG1dP4KC4c1cLMkl2znTTVstOmY15WWl+Od
	 F75tnqxsJjFtRFrEVI0TMEWyNKN7nHCAM9v0f+fO0FBEFSEMoJUhJehvAEKGxDIDmfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wbLCg56OIt9akwVGYBPK5nHI/5/Cl9jda14FETuEiAs=;
	b=gwC7MmyLJ5DlYx6nUlkyipJJazOxxCkrUvQabohAajN5JzEqqY/HzuSKa6GCt/y5HD7n
	 FMkjMyWiS1xIsjZlbmw03sKnWAadg3LA425etdRYVNtmen0D3qbpVG6kLFJ50fftyLaeF
	 Koo0R0ZNHo+ZAdOerhAcbkJ2ZV1E879N+2S8OrCnowiYV9EuSu4IswKtcsbbxMS3RSJtr
	 MnrXsgEoHIkzMQs8S3tLFBaMYpgb+STiTD90Fzxt/DcUrCLmLra3GUcWNN+h26U87IlzV
	 bCoudLT+PNzKLR/9QxpBoK1NEGZgtOI79JwE/opIpvL+WMAqpm9QQlbtH596aQGiSsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZBAFXej;
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20716606A682
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 08:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20716606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZBAFXej
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce46f959180so115910a12.0
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 00:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445394; x=1799050194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wbLCg56OIt9akwVGYBPK5nHI/5/Cl9jda14FETuEiAs=;
        b=gZBAFXejs34aMs4L1hlad0Ve0F+i5PdQ8NwWPhl3XqsjTX76odyBM6fFgwzKnMtCeu
         IGjDXcyuZrfD9TkV37dr6VkwkBQ3vkkCD8pAMgZ+J1s+OZ1vvV5a0GNQPEE10ovi3Ia4
         Hg4ovmw2h3z+n2BgOlKBkuD3mnukXhg89mc2fJnPjzADpT7HSJ9N5m1oOcjU6wybb6h7
         0tVk9662XS9s8pHree0jRkod7CIx6XHXK2L5VwoNmZWjKaz7D7U1Y45jc48cFd2oJZdO
         YNRi70wiGniF0eA8NLWAXUr1bJKjX8TzRQ5vEnVS41pxrUmU6ww1ETM3z24iJ1xd/SNX
         TUZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445394; x=1799050194;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wbLCg56OIt9akwVGYBPK5nHI/5/Cl9jda14FETuEiAs=;
        b=hlj+ByB+NMOooRAYIstLyU58fmAONW/ts2TRQIEgGIa1k+U/31zKIMdjQMECr5Btrn
         R/Hj7SqbmetBf/pvquEKGyDmR7KTOSA2GLOejoQ5gLOLE9gJDx4UKk777gOTAxw346G9
         tn0iqcs46O6nZHCmilM0ct1qauBsnkSMkes5IFUU3HWRNAONjrVN8TDVeUxzC+6AoEE7
         HYi/nWM2Zb7sMcMetPCTjvJkJfAoKc2HXNDF6h+fG0h3zAtrdRIzFc7HX1dRGvOM82tO
         Wls3rwMOiW2AWxOQ3LUc3YDAFqHe2hIxdkS5Ti1OvfbiEInttYZT0XArMF+vLZ1cT1bn
         gBjw==
X-Forwarded-Encrypted: i=1; AL+hErFJoZE+r3yQz/o5ZMvIQmiGQ6PahFj16qSzSC0RQA+X+dfhWuC153/svyGBUQcXwHPjd/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEutLM7QP9j0abkRjnVRJe1VsI4zfnGUiNStEkBLHKSooBvpF94
	ZPOVK2aGqDrM3+2OLScwt245BpEGOOsrzKrn3Z7TYVdd9NrQHyQ3C7IO
X-Gm-Gg: AZFdTZfCHFq7YGx6FI45/RNJ4L8cDX+4rOtz/XTPA6Sr0L6AsFc8V519XhcCt2tsPuP
	MYlXaccDYsqIB23bDl7P4kvGc66lbdml4JKPm8DcfXhCDIA2Mk0SqD6BcrfcGlaP1mBGLGhZIsP
	S2lXeBvD15wiHbZ2QDCXpBN6wJVD8OJu8UEBv+BDYDKMxoe1u9FXFehUWc8m/ZjBRE/bjRPlFWG
	sYgthl1SPxClRN99gomzgFwTXrbF+oF0Jv5oAZAYdLFx6U7Ruu63PeFDen1Mw8AtXuRAKFDdkAU
	X3FUb6j1zx4ITxPqfJI8iKGXLziUtNG8TnXruu6/ilMGq7RnJPGtzxSep4We2GeRdia9Y0wRPCT
	IJrM5EIp1j2VdrXgQ6uyTlSpC8w/4jigRT5r5KgO7ss79/cYTdfwmj0ZcZI3XqgTeYyobIsUEfc
	C8McPymZCawyNWsb/iy9IqKk17Q/S+g8eoyejWl5PncChpYUDUOPDRoPGrsi7bZZEszx+SP5SmV
	3ZO84zXMuoLl0Rp2nKAUI7Wh+MzRzpkhxF9tv/i/XR/BMP1yNXuBsO7AMk+krAQcXKiJkFTZVvJ
	oH67V50FrOiMjKYhq4APUQG63ALhZEz/dRF884xeGIwA2rGUrXkNtIOSj+0=
X-Received: by 2002:a05:6a00:4484:b0:8df:a2ac:69d0 with SMTP id d2e1a72fcca58-8f274dc9da5mr13052891b3a.31.1798445394353;
        Mon, 28 Dec 2026 00:09:54 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm19529339b3a.30.2026.12.28.00.09.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:09:54 -0800 (PST)
From: l1za0.sec@gmail.com
To: joshwash@google.com,
	hramamurthy@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	martin.lau@linux.dev,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev
Cc: jordanrhee@google.com,
	nktgrg@google.com,
	maolson@google.com,
	eddiephillips@google.com,
	kees@kernel.org,
	jeroendb@google.com,
	pkaligineedi@google.com,
	willemb@google.com,
	liuhangbin@gmail.com,
	toke@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>
Subject: [PATCH v2 0/3] gve: fix DQO AF_XDP failure-path buffer leaks
Date: Mon, 28 Dec 2026 16:09:23 +0800
Message-Id: <20261228080926.1415359-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

This series fixes the remaining DQO AF_XDP failure-path leaks reported
against v1.

Patch 1 keeps the original redirect failure cleanup, but no longer
claims that every failed redirect leaves the XSK buffer with the
driver.  In the current tree, xsk_rcv_zc() can already have returned it
and a non-XSKMAP redirect can already have converted it.

Patch 2 closes the XDP_TX leak: after a successful zero-copy conversion,
gve_xdp_xmit_one_dqo() can fail without taking ownership of the copied
page.

Patch 3 fixes the ownership of the frame copied for non-XSKMAP
redirects.  Instead of freeing the XSK buffer in
xdp_convert_zc_to_xdp_frame() and then leaking the copy when the redirect
fails, xdp_do_redirect() keeps the XSK buffer owned by the caller until
the copy has been redirected.  The copy is returned on error and the XSK
buffer on success.  The existing helper still releases the buffer, as
its XDP_TX users expect.

v2:
- Reword the redirect fix and state the affected failure paths accurately.
- Add the XDP_TX frame leak fix.
- Add the core frame-redirect ownership fix.

Testing:
Validated on Linux 7.4.0-rc7 at base commit
9e74372f2d5d53703018ea93805f0f3315399193 in a QEMU 10.0.3 TCG x86_64
guest with a restricted GVE runtime harness.  It calls the compiled
gve_xsk_done_dqo() and the real xdp_do_redirect() with synthetic xsk
frames; there is no GVE PCI function, DMA, real XDP program, AF_XDP
socket or UMEM.

Five fresh baseline boots leak the unconverted XSK buffer on redirect
failure, the page copied for XDP_TX on transmit failure, and the page
copied for a failed non-XSKMAP redirect.  With the series, ten fresh
boots return all three redirected XSK buffers and the converted pages;
after a non-XSKMAP redirect error the original XSK buffer is still owned
by the caller (pool_free 0, list_node empty) and the non-XSK frame
control is not released by the core.  No WARNING, BUG, Oops or panic
was observed.  Intermediate builds attribute the three changes
separately: patch 1 fixes only the unconverted redirect, patch 2 only
the XDP_TX copy, and patch 3 the frame-redirect copy.

Haocheng Yu (3):
  gve: free XSK buffer when DQO redirect fails
  gve: free converted XDP frame when DQO XDP_TX fails
  xdp: do not release the ZC buffer when a frame redirect fails

 drivers/net/ethernet/google/gve/gve_rx_dqo.c |  7 +++++-
 include/net/xdp.h                            |  2 ++
 net/core/filter.c                            | 23 ++++++++++++++++++--
 net/core/xdp.c                               | 19 ++++++++++++++--
 4 files changed, 46 insertions(+), 5 deletions(-)

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.51.0
