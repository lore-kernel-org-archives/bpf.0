Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821251;
	b=yWhaNVNYRRBCKLqEKPWuXmhNXZ7t5NVagCf6viiZB4mtezlE3CrKXC9+DWwp0LFkG8cV
	 lBW4lk44VEb3xvoK0BAYA4gZSsyCq6ysJAsB0AJUKstmKT8G3ObKIh8UV3kxLTx4qkb1s
	 C3XmYdVpM93a0wmyLTjk+CtslVGMfmMAW0gbSW+0Qm8RkTsBP+H9nAu18HzGQy98wDtpn
	 6+4f3aln3DbYbWQyhap+ZZnCH0VXD2lnZ/+VJBpCE1sKFuEQZa5ubXCG1dJUyXdz0Aeig
	 PLgnUiWo47RTqJeMS1v00OCvgK7j3zWgZIyavFxSyiA82PnlB9gUKzu6luwblVTnbkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XcoqG+VYQrKtm7SALqeYVCrAdMYHIO+46zaZQMn80gE=;
	b=ttWhPl9Icu4L3G6usWoCFJj6k18G11Mj+AqgMUDABkzsu3cKksVG90BtAMGI00PNsiLn
	 7tYFSRU5J63cX+a9SYgGWrgEp13BZ0jUKpcN58z+naWmsDxNkxpetqUk36OX1G9IXf+NW
	 XXbbQwz9+STq1MtY5fXErk0P5vBX8HTHTcFXLCHl4F+PcslvbPlBlq8hL3rSqQ/kIVcJ6
	 gIalRC2U6CTkb7QV3yW1ht0Pp9njXQUlGMHeZPtzZdGKMPVbzsvAauisdFR+2ifSy6J2F
	 kL6uSjWnHLanzto8B/K6lyZJdvXWaKxuuhCrxcedLmKdTbkAdt5gen68VCC8g8TsMyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exhOM1gK;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C236F606A32D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 13:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C236F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exhOM1gK
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso7295705e9.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 05:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821249; x=1797426049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XcoqG+VYQrKtm7SALqeYVCrAdMYHIO+46zaZQMn80gE=;
        b=exhOM1gKmJcDxmisGCjcQcc1PXRaTb5dAE/U8EQ2Fv7wQxAeDdDnCwiJhOaT/nfXLP
         IvykNbqqa1Z6eHcGZfi83HZhbCpCxKAoKI+EaOG4zSsJkTtd6QVq/WoXgBHXTUqhATe2
         rsblLTHj3Rh3qyEPjaKdNC5+H06CaMgbkyuMBfkeNOz1zLA5/E5/IDhMcu6nvQdE9eRr
         bmtt8q8UNlk7NoxMI1DMa3EPtyNg/XuvzG/qsNqYWltbQ9MfD3gAFhgLXu5vtggNuMfh
         sw58XTufMMe2JzUp66uQUPOnsmyoiLPIZudmE8K7F/mwZzQhyKc47bDY/aSAKRS1oNNF
         Hefw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821249; x=1797426049;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XcoqG+VYQrKtm7SALqeYVCrAdMYHIO+46zaZQMn80gE=;
        b=VqcsNkDj7uvgzY5TdC17QFbiARTqR+vVn4Iy37ZqsygLg8WzyVx4iSz5aSKom6NMLN
         YOSCriOBsKHLe+0cIyd0sI0NvNJYvUuf+3+oifMCuW3Ng5gpFUbWHW7VsDfz8Wx3Ducg
         wFMQhw8/Z7jTQ1fAORevwRvZ4gCRC54KebzgdBy14MMG4vyiX15sHA1S479u1CxddaI1
         kUwiFU2K7kz9xKdKibtc11Hgg2F2URN/b0xrwpzCQGBC67HHHALWJ1ZvzCVhji+4D33/
         s+Ay8eS4cUyTwPRd85nbIM8QSSSIZYykboMqVDnO+DZkiZTK+yjInaU2UHE1FtFoP3Op
         rzDQ==
X-Forwarded-Encrypted: i=1; AL+hErE8C3DlHoDykfaEcbWOoCeRDeAAHFg5bWsXny59BZcQsfq3IgbhrxsRA3Dy5DM4/V/n+oI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TmtMo160ZScl8dE8184ShUUcdaEC32te7xysF9SnjOVmP43u2
	w5nOD9EF6cwpmuKIozJMI5PSczrS5bUqWr6e46L5UUoH1hWAAHDN0GYo
X-Gm-Gg: AZFdTZcyf84k1BUTqb9Kgwn1BjQzchgYChKGv+w/9SebM9r58r0q1yM0fRNZWsH8Q2S
	a0jR/3kbujDrcGwXZjd+oi6DKis/cWFW/a2FxBy/hw0MzmnzuoPBrQ2mjS552P/8LKCseEGoCZY
	a525FfEp7H9O/JOzNt5UtR8Q6HyzYEQuMEzLfVa4wakzkMXNRaTe55WMY2QWjSGm4a2bPgvd1/L
	VOEp2OdFdeVW+nzGUymsnKTnAErjgQ/wOMv70jisoUt3ziTGmCKOiKqBKO0zBb4/E3pn8PHpHJq
	arXhloYRiFT6A6XAPZ5W28dvrRos0/Ke2DEFYAsAyXq5evHWahcQ8/YC94GH0sq2WwXnGt0Il8X
	HU26oyS78pl7Ha+dNA/5YiMs6geFUpwBl4/+gdrJnmbkVcMwIDcLUdgDY6Oq0OeRfjBhCtK4x0K
	dMiZrE+WcEts//gURrJeLqH0DjJ7h3uI6crEkyzSFDOn27PBD5XKlbD2PDRDxbfY/Erki0nCGQX
	jqdfkdGVeUPEpJvLvNT3Vki8MCqytDR2T3p8R2tbvLfPYFEh6KHBZP0GhDZLKWyhGbWRFeTQr2X
	j7P1gkNK8eIAc67UxA/ey9ookJvqOEkxDjPd8SjBJmdN/t0807vUdZgrl2ifdSn83aKPOEGAgFA
	Z
X-Received: by 2002:a05:600c:4e01:b0:4bc:866:305 with SMTP id 5b1f17b1804b1-4bc0ed2ef3dmr52285235e9.25.1796821248923;
        Wed, 09 Dec 2026 05:00:48 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11da3e85sm49550125e9.9.2026.12.09.05.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:00:48 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH v2 0/2] tracepoint: Fix stale probe data in system call tracepoints
Date: Wed,  9 Dec 2026 14:00:26 +0100
Message-ID: <20261209130030.110787-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

System call tracepoints protect their probes with RCU Tasks Trace
only, but switching a static call to a single probe waits only for RCU
and tracepoint_srcu readers.  A preempted reader can then call the new
probe with the old probe's data, and crash in ftrace_syscall_enter() or
bpf_trace_run2().

Patch 1 fixes this by switching the static call of a faultable
tracepoint to a single probe only after an RCU Tasks Trace grace
period, from a work item, and keeping it on __traceiter_*() until then.
Nothing waits for the grace period under tracepoints_mutex, so a probe
sleeping in a page fault only delays the switch.

Patch 2 drops the RCU and tracepoint_srcu snapshots and waits, which
faultable tracepoints no longer need.  Patch 1 alone fixes the bug, so
patch 2 can wait for the next merge window, or be squashed into patch 1
if that is preferred.

Tested as in v1 (see the v1 notes of patch 1), on v7.4-rc5 in x86-64
KVM guests.  Both race sequences oops in 3 of 3 runs without the
series, and in none with patch 1 alone or with both patches.  Once the
grace period has elapsed, a single probe is called directly, as without
the series, and getppid() with one perf probe takes within 1 ns of
v7.4-rc5.  ftracetest: 164 passed, 0 failed in all three cases.

Changes in v2:
- Keep the static call for a single probe, switching it after an RCU
  Tasks Trace grace period, instead of always using __traceiter_*()
  (Steven, Mathieu).
- Drop the comment and join the condition in tracepoint_update_call()
  (Steven).
- Patch 2 no longer changes tracepoint_update_call().

v1: https://lore.kernel.org/r/20261204153452.17096-1-parri.andrea@gmail.com

The bug was found with the help of an LLM, which was also used to write
both patches, their changelogs and the tests.

Andrea Parri (2):
  tracepoint: Defer static call switching for faultable tracepoints
  tracepoint: Skip grace period snapshots for faultable tracepoints

 kernel/tracepoint.c | 99 +++++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 88 insertions(+), 11 deletions(-)

-- 
2.53.0

