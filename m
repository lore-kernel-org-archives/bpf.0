Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754423;
	b=p6IdZQG10s151u08jHKArkwjID65w49UnNcbBaF6d9A/cZ5Gf2OKU3tzyoWYmwh0S/93
	 oWhfZkA5kD4wG/XbMQZcvRO6to7ga97erUlli8MAjFz5MI3NRUKnFqTqMZPRraXZmqNyu
	 Ky2FZ5tkMPhhPVH/Y3+bI+FfSCcf79ving3KDPkqH7OUkQ5eLSFAnoQiz0ukAYxJWNRkN
	 fsZiWiNIoR7+gStiLQb9Jvo7/gel+Y5uiAM7lrq3KNAbsGZWLvyhfqositnnybJ8AzZb9
	 ks420LIveiyCjJblczj9/W6F/5tW8md2H3itT33zg0+LCXVnJXoxtzKoMkPhXpItUOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DwgXlNgEW1zEw/GFW1dD01xq4hxoiTOH/jwJ3/ugpeU=;
	b=gDdPxYTnbfXfqg+g3HbJJtdmiDZ9TezSYLShkat28OEueF6UfZC85E8oz2vte1qdz/bb
	 8Ca3O0YcIb+VFhMS6pXQhLPlYVNs3yNbqmeaegm3g5kV3RhN2P/4ekj6AThUKBL4NLhIR
	 QzXNThSIxzr8qwEzy7OP9SY21Ugh8Og4zEUZMNGAvSBvaI9c/8+bCZqQlQItdF9y5v+Mp
	 OPGz66EO8zIJVSikz9WiaFw673lpIExCqxkAFjqoJVN+1bg+n+7wgDCYQmgVBrDzO0YcF
	 uTegmd0Qw5rkwBkqc1sLVhTqGIMdDrwQ0/90aAQegiDUNLJ81/4kNTcHFflDciAfuuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yp4yZe/m";
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA77E606A335
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 08:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA77E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yp4yZe/m
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f53bb01f69so18939435ad.0
        for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 00:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797754422; x=1798359222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DwgXlNgEW1zEw/GFW1dD01xq4hxoiTOH/jwJ3/ugpeU=;
        b=yp4yZe/mnocTJqGxVR1sg5bUI4M856zN83FZAC2FANbOkTi/35YCJpinEG7trL/dIQ
         F5ZvIgcsKnbLMLwHFAi+JALwIck8ncaAW4DyxDFUM9SVTxQ2EsWF0p5rUsO4zLEXuL6X
         FaOzXLI/SHadU8Ixc5DQ0kDNZMIuG20eoNZ1XqAdJdmtAO/fDLnam28AZ8D8zMik6wia
         VuSBr0TbFfBzIb48WQXRvxDjeCvoU1E4WoORobNbXQ9DzS3kYnoeLAm3PcVFX6D1AS0E
         WTIFHwNMAsA4Q8wlydJnKD+y9vf67EibQdyYRNssIxec+6XBN8iLuwGSk+8rokZ4qULd
         Pbeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797754422; x=1798359222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DwgXlNgEW1zEw/GFW1dD01xq4hxoiTOH/jwJ3/ugpeU=;
        b=QAXsmdDyLKx/TpyJ2znK+QFW9bGb/r0lEGumztomFQKVnAyYUV9VlYYQsTxH71LKa9
         3+f/9x1quhdlgx3MxnDXpDUQH09hOKK2PGGqaGR3faOBJGwNBPHpfpX2qO/prbrReM6P
         ldiCd6/lhjMqEsYX26wWY1MTqlbNi/6mCe2jExj9AoysKxHoa7wtF5Mt7J99lpJsAv2Q
         R1764tF6CgKzxj7ArqpCU7hL1XX0QI5YZkeaLTDxljvXfHom6b3N+AYhOwmW4ek8krHY
         yO//B2B+LaV7TvmyIpOX505OWqPQAo+KgLl2xRTC89thajTTnKPqTXM1cCrcn3zJlSAb
         eJ8A==
X-Gm-Message-State: AB4q+uFN8pWe3pZUy5HxyuGDeDkTSCKi0qHKBiODQ2toz9uY+/pL4IJ9
	Sjnv2a0wX+zGn0WZHprN456gddPekcz9xNAthhzOqEp13aHxJUPVSDPSHn0xF7xv
X-Gm-Gg: AZFdTZdg9abzgEax3D0dpciioO/1G9v6u0XvDETnVt0KvrO66iYApHuN+GEAgN49C9E
	2fOwAv5BkEFJ9UWGReLyKXbQ8uVe/JWY3mX+YtaIcSntvHt8Fjdc53tKebQ6RkkzIRLrHuYIRW+
	Rm/vun6iqx1SxbZsrk3nZIz3YRGVg0j8HeJOR9K2XhXfEJejCKFA7zbBcFjkRKO8ehKvYn0XvSG
	r3H9zKysXMSijCTt6k+DmKoQc7bk9PMgIH6skIwwC7/d4CT7tRU1zrlppES/38QIvn6IaTcHOx+
	uh8nz2gwkgewQZR3NE/L66lYt/qudhZGwji98R9lu4ANFv15rnlYRprGDePL2JzIEkI0X9sN5mE
	pycIuVm/hBXysoWCTVaep51AHR4wz3eA6d6T3hXGeceEIMbZjp0IwsvQPT1PvOVPGAVpq2zZ32D
	TJWdGENSacF9kCqjxVlc99sXqfdrYf33JEbGakJc8hTZ61wT67x8Evqaj1OVLAmI5uiZGrFeskP
	qqrpl9I5AY/f4k7jhju2v6Oc5ZJtNkxCXZmwisx3y7mqa9piqXtOUx9I/ZXmQBt7OrloYniRiT4
	g01C9iXZHpUNa+76VZZermjvP++GtkqPyogM1z9x8/CNlo3/rl8M4p7z+AasiaA21sqXDweLJca
	e4Jcjvpd2CrNkEYuL7qdArYGMM88MXHl2HfmYlR9CwdQppN1UnVDjTLo4Uw==
X-Received: by 2002:a17:902:f792:b0:2e9:6b5b:3db6 with SMTP id d9443c01a7336-2f590ec267amr27585975ad.30.1797754422061;
        Sun, 20 Dec 2026 00:13:42 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52d22fsm22057595ad.75.2026.12.20.00.13.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:13:41 -0800 (PST)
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
Subject: [PATCH bpf-next v2 0/2] bpf: Fill a narrow read from inside an 8-byte scalar spill
Date: Sun, 20 Dec 2026 00:12:13 -0800
Message-ID: <20261220081215.3950615-1-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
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

A read of 1, 2 or 4 bytes from an 8-byte scalar spill gets the spilled
value only when it starts at the low end of the spill; at any other
offset it gets an unknown scalar. clang -O2 emits such reads, for example
for a struct passed to a bpf_loop() callback (patch 1). This series fills
such a read with the spill shifted right by the position of the read, as
Alexei suggested in his review of v1, and keeps a constant 8-byte spill
whose low half is dead.

Testing, on x86_64 with the selftests config, bpf-next 6eb627effe3d
with and without the series:
- The bpf_loop() example of patch 1, built with clang -O2: rejected
  without the series, accepted with it.
- test_progs, test_progs-no_alu32 and test_progs-cpuv4 -t verifier:
  verifier_spill_fill fails without the series (the new tests) and
  passes with it. Seven other groups fail in the same way with and
  without the series (verifier_ctx, default_trusted_ptr, kfunc_uninit,
  kfunc_uninit_multi, private_stack, tailcall_jit, zext: they need
  bpf_testmod, which does not load on this machine).
- veristat over the clang-20 objects of bpf-corpus (all projects,
  239104 programs): the same 233325 programs load with and without the
  series. 24 programs need fewer instructions and 29 fewer states (the
  largest change: retsnoop retsn_inj_*, 6646 -> 6430 insns); no program
  needs more.

Changes in v2:
- Drop patch 2 of v1 (a 4-byte spill into the half of a slot closer to
  FP). It lost the equation of a 4-byte spill and was costly to verify.
- Replace patches 1, 3 and 4 of v1 with Alexei's diff: any fill inside a
  spill is the spill shifted right by its position, on either endianness;
  a constant 8-byte spill is kept when its low half is dead.
- Put the bpf_loop() example in the commit log of patch 1.
- Write the three new selftests out without a macro (checkpatch).
- Drop the RFC tag.

v1: https://lore.kernel.org/bpf/20261207212227.1207691-1-priya13swarn@gmail.com/


Swarn Priya (2):
  bpf: Fill a narrow read from inside an 8-byte scalar spill
  selftests/bpf: Test narrow reads from inside an 8-byte scalar spill

 kernel/bpf/states.c                           |  3 +
 kernel/bpf/verifier.c                         | 33 +++++----
 .../selftests/bpf/progs/verifier_spill_fill.c | 73 ++++++++++++++++++-
 3 files changed, 95 insertions(+), 14 deletions(-)


base-commit: 6eb627effe3d01088c29ad34b9d9434141efd8a3
-- 
2.53.0

