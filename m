Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332702;
	b=04Wk6YRk/YsNvLeRDEePNRwHd0R3bXRf0/EjJMXPoh/vFH3ytp6KN/ps2q73vohQ8Yqc
	 C2yn7GKDbrprqB0+KPc1UgNGbHw/2ezGh/nIg4cwaNSS+GabVXLdP2olsrBvDpp5tdEo8
	 DvOk0xrw+mw2pO7hXTi1seBaWblugV1g3E14Bt52hiOlYH1iuyFLAFw6cuCmHarmTYw3l
	 pItRDjDnT03wW01yYUXvOp9Cze94sqkzUUA77GZeY6DXzN2+NOaxhsdL3GvUO7rIN5CK9
	 JNi8KGhBw0lJ+GHPL+CZ9TeLf+5Z/vuWqBvcjJ9Xs718pfo7T0mpnhH4r1PXQ6XRKCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=M3X3h4Dm0cTDJuQYn4cMA3Mz2AReBPcl58y97hma72w=;
	b=ETIViodNOBRuN3VM0BNx/oKWjnqvBW8Tpvc1mFfUjQmuaZvjB+onIPvEp+Ijk18TzWTV
	 A380yGSnkJ5bLk9ywwhTR7kBuwYMpifEnrKyiGD/YdsH7GwVb7AIFXkhh12727M3ShvOS
	 cyqHcCqZDB5LY/5scqR1I5/WMzS/YzUUu5j3fO0DwH98zP3AjWd5BpHOuJEspRP0rSfPs
	 dwpsc8AIVqY55kGZgsScsaF28OJjYhOMsDvsEyOLS8yAr0xiNb8KRsizq7ywu+6Y1H1Rs
	 1CV5dNVI1UMO26MJ1AjgwgiFoWXKD7bbyJQ+u5aU4L1o/0qCvghzmjxIlvFz7QsnzYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YevAFfqY;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FD4606A327
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 11:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71FD4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YevAFfqY
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so136575c88.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 03:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332701; x=1797937501; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M3X3h4Dm0cTDJuQYn4cMA3Mz2AReBPcl58y97hma72w=;
        b=YevAFfqYNLEBjOcK4YvydpvkuoYh50DaroVZIT4VcMsdHVVilI/PhpZA2d+QozSb1l
         nvRwvuInrDBIiFn73DC2tWUU9Y63Ty0cCpDkKWjVxT6ElIAKaR+VQQs9J32bAOgUV3a4
         ZOEJLX1BTQjbMtvvNkJ6urPuOaAdEK4z3Ch2k6DA8DVn1TQt4DHNIj38VpY3ggPB7xVd
         rONTWJalWohz+3t/zLH7zHynNt9TuyN2JKGhEwZyan+zpt3YBxHrFqxn6euVOJYkG0Qx
         GThHorOK1IEWW+cz+GZEx6vrf+BFPFeyAeBEBjTpK1nAuVVvS0qv66jmFIgHOIjuw7dS
         pvqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332701; x=1797937501;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M3X3h4Dm0cTDJuQYn4cMA3Mz2AReBPcl58y97hma72w=;
        b=AItsUTI0pEpzUrwZnbzt8qA/fBPke4UsOgSc9EOOedUN38nqJLuxQ15BebScSN67TW
         lmm9mDPZjIY4eQ6YaVXvINNcWyNIGfxzNB/MpBcGRcR60e4D45GFbkE5Sxclzwd3l/qU
         7U8oIk0XPOWGMvqINXcprMR0M7aKVihLVfxotVQw7jZjRHrRhyt2S06XmVTbLgfeTxzO
         7YHfTdqDiFgycrR89l0C5mdHkfFsJ9CyZP6dr8igyRvXTkSjHNZSU6M7efq5K4tl3Cnx
         wXYMMeJydCLN8nsgf+3p1x924eWCYCtW6OvbWsx2HZlOJS7P1vhsM5i/2cDcc8xMo+HR
         nPpA==
X-Forwarded-Encrypted: i=1; AL+hErGpzMSSPCS9m7O1SKClbG+K8GnUP2x/EG6cvZRNT5c47cdgu+bxWWO23O28L9ZE5YREtt8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHb65AezN+YtXVMafcrkDBqmGCSFciy9M3tufa4k+RbURQZooQA
	Fr6NiQNg4MEvVoLmvtmYPoto30MpqVJ5A516wIVJQ+TfGDKqaIOucsZ3
X-Gm-Gg: AZFdTZcMvwipvXZrRJv+7vnE/z5iF/lirl9e4ZfVvNHOqJP/Lj62sl+LRVymtIFAnHJ
	KDSqiaQmNQb6r14AjTUBmget/Zhytf871mqc3caAN1f82MoOls7HwtGpxoMHfmi0gN+GUN3AG/H
	AtbeiUNEQUrR2gDEe+ulfiQ24eLp1UtZ/FrGqJ2nwvX3ZOtdufVBbG/bINQ64M5uYZrYID9DSQi
	peMA3TzU/NtuOHaipmYJe5BRaRUOhrZa/Ae/fcT1gDq305MKsiDOVHIPhHNBLC5fqZ4nLlzqqQA
	kFcYgaLRbqZeaYfGgokCqsXKV1wEiiyfGEDoJn7KZFQrYycsTYLZhJbfwwqLZ8lqpgImkTpVipT
	oSvgap+PL4CGxR8xA4f41ksNNmkUMgLETcxHhRG1oy4TdECwITZ98TSQq60X1mFf66Ef9DZZRnh
	alql01zwKJdRc3x5n/U6j5/yNJ42W/hzfOaiZ1KDjMloKTjk18qWyQourWf3mNqFSVcy4UcFoeP
	pnRlr3+Q/2OAn5XNEm8TFkVHEiJ8OMl0HGgCxSGFUD9CiNhA5Hd4I095ZitHOeBDH9afwpIduIq
	YL7jsSQ7yIwHuz3hu6tESFzhoWarKO8VvlfsZ3EH34gUATCM6xTkTMSVxOYacy3kjH1u1b+Cn4M
	L1s8/bc9wTA==
X-Received: by 2002:a05:7023:a4c:b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1b62693a184mr6752523c88.29.1797332701361;
        Tue, 15 Dec 2026 03:05:01 -0800 (PST)
Received: from [127.0.1.1] ([108.181.4.107])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm3394741c88.2.2026.12.15.03.04.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:05:00 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Subject: [RFC PATCH 0/3] io_uring/net: expose sockaddr filter context for
 SENDMSG and BIND
Date: Tue, 15 Dec 2026 03:03:55 -0800
Message-Id: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBAFf6Xs2YUkRAVvUhCPUryJB5Ns4gqmk
 m1FKP13Uz3Oe8xMIFSYBHbNBIXeLNznCnrVgL/fciLkUBmMMhtttEVnkXscC+eEQjk8JaHjHFC
 Z6KNdq61zBFV/FYr8+aUv0B3aZTvtz+0Rrv9XRvcgPyx1mOcv65SAW4oAAAA=
X-Change-ID: 20261214-b4-io-uring-sendmsg-bind-02fcf4507bbe
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, 
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
X-Mailer: b4 0.15.2

Hi,

This is an RFC. The cBPF admission filters currently expose a sockaddr
context for CONNECT and open_how for OPENAT/OPENAT2, plus socket
creation fields for SOCKET. Two opcodes that carry a sockaddr are still
invisible to filters: SENDMSG/SENDMSG_ZC can pass a destination via
msg_name, and BIND passes the local address.

That means a policy that constrains CONNECT destinations can be bypassed
by using SENDMSG on an unconnected socket, and BIND cannot be filtered
by local address at all. The RFC patches extend the existing filter
context to those opcodes.

Design points I'd like feedback on:

1. Reuse the CONNECT sockaddr layout via a shared
   struct io_uring_bpf_sockaddr and add sendmsg/bind union members. The
   layout and size of struct io_uring_bpf_ctx are unchanged. Is this
   UAPI shape acceptable?
2. SENDMSG with no msg_name leaves the context zeroed, since the
   destination is the socket's already connected peer and is not part of
   the request. Is that the behavior you'd expect from a filter?
3. Should BIND be part of this series, or kept separate?
4. Longer term, is extending per-opcode context the right direction, or
   would you prefer a different model for opcodes whose arguments cannot
   be safely or sufficiently exposed (e.g., paths, uring_cmd)?

Known limitation: like CONNECT today, non-INET families are family-only;
AF_UNIX paths and similar data are not exposed.

The patches are RFC/POC and not intended for merge as-is. I have
liburing tests prototyped (SENDMSG destination allowed/denied, no
msg_name, SENDMSG_ZC denial, BIND explicit port vs port 0) that ran
against a patched 7.4-rc5 kernel in QEMU. I will post them with the
formal series once the direction is agreed.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
Zixin Wang (3):
      io_uring/net: add shared sockaddr filter context
      io_uring/net: allow filtering on SENDMSG destination
      io_uring/net: allow filtering on BIND address

 include/uapi/linux/io_uring/bpf_filter.h | 41 +++++++++++++--------
 io_uring/net.c                           | 61 +++++++++++++++++++++++---------
 io_uring/net.h                           | 12 +++++++
 io_uring/opdef.c                         |  6 ++++
 4 files changed, 90 insertions(+), 30 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261214-b4-io-uring-sendmsg-bind-02fcf4507bbe

Best regards,
--  
Zixin Wang <w1355457260@gmail.com>

