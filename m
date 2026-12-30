Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646436;
	b=wDZ3yPYmQXK3zDJpHeZwCxV/wcTl3MyYLl25GnKPaCh24C6EhjRdpausBwERVyZArX7Y
	 S4g9gouJu6RfObM1ywr2oP008Jvh4e5RAol8ZYC6gy1CyO5+tZ48bsnq0OgyVH/cFXs8h
	 krgiWmLGtJGoRoeKafL3k5wMZEj5JyHPi/R7gLMl9/oLi8s/XiypVwvy/yiVYZ6XVjSIp
	 g4bpZZC67VQncoVV4vK1glwN43rGNE56ItLKITWAkM/7u2TyDdGGL+4LgUtN1uifL13TV
	 x/yGLB0hEcRSSOVzOTTXdXED4y2jiNYDdJv7cOTiruVhxPKM0wy7WHGx7N5ms4tIQhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=19CHpdikl9YUlfu9YyyAHQyywF/snlcEz06XfMSlAZ0=;
	b=VLlOkey/TCNgt/8BkvlMCe/E9Zrsl+4YqIbIqiJ4fw2T2r1EdF1sst6qPtd2VqDgvraP
	 D6duYPXsiqQEaz+MCrngduEbfNdx01KQCN9Ml8N+n11XMkCREGwrOjRrHKPpP6DvJquMU
	 UuFKDIK6AeXw1ctcDn4LjvBH3qE1Cs/x5fD7+nBVso0ZvGdFS2Fu5H1yv5L1PPP4ZKC3w
	 lvQfMEu3tdc2jp4YMTO8+24025ulGLhAxKgZTkJQzdhSLXSjGej5TO0A/VlrHH7/PlVUE
	 sXblCucDBd/zjQDuRcxj7Eo2CgW413VDGfln83BfqejnxjvJHfjO/WAZN4LemDd8/sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L597s+fm;
	arc=none smtp.remote-ip=74.125.231.73
Received: from mail-oa2-f9.google.com (mail-oa2-f9.google.com [74.125.231.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2391606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 16:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2391606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L597s+fm
Received: by mail-oa2-f9.google.com with SMTP id 586e51a60fabf-5145b2d20beso2794792fac.0
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 08:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646434; x=1799251234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=19CHpdikl9YUlfu9YyyAHQyywF/snlcEz06XfMSlAZ0=;
        b=L597s+fmMC5k0cW1WBy0JalJuzKtuyOZ+Z/MKJTtiYE5vkVVNwGRhnNBfV9Dt1dS9M
         juhQeG4MJeWqXTCa+EKFn8ZuDUGHNDHlxzqlKkxMFOabVnB7e89Oq55EEgcNo/Dzcgf2
         t0Wt2AYvOLk6vOA9ax85qTDU3U9H8jVIfDHiID/gSVm6xJ7YOke+cWcPqm59JpbllGAE
         ngDZrJJ9FoSlqSAtswj8ic2C9AmynFzl0MnCwaJfb6e9J79fEAvn5csUtRhwX+YwbRoS
         5g8SrNtqFDAGCf1FZQS1AuojGjk7O9QHtj7z7CzVC9GbW+kYK/15xslaDQK3CQjV04B2
         1tnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646434; x=1799251234;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=19CHpdikl9YUlfu9YyyAHQyywF/snlcEz06XfMSlAZ0=;
        b=HcMCUbmViIwa/CfA/TtmMw+rwKkud3Mbw3b4FmewWUfLBlxWj2c/ju5fqvH/G28+Oo
         lfMtdjxnoemfArY+YVFQ+Ui4U0Q/vOcFPOAmPU2mUVfUfhm/N2EMos7mldAr3PsnzheG
         gANQpczbgOPWRDLdDzUFS9JgIQu88tN3gHQ9o7EotLh96MRFJkHnicozr+bdxvyy+N05
         Tcy5IUaa7ijTCF8FXCYiwD49PYfDQDLfGHIrzzrvgeEn24i8puAN8VfhUkqe9FogIpHg
         U+BEhnCUG1FcTgzfrXeMJFq3iFnbwisC/U30g1cCRboQd3pGfJ+eDjQozxl+mU9rfAsE
         MTzQ==
X-Gm-Message-State: AB4q+uGntdQRkIaXwyl96RU+FoRkIdDUpzGloHVUBpppGJ3x1tnIqIUM
	YpZm1hpFRFAS8GcgnbOo+AN40BrVbZkltGX3czclwHB8mrM7cWGtzzCXfz1sSBy4
X-Gm-Gg: AZFdTZdTthPCafoq8elY6gzWkGQ1Oo/oL/sq/uBfm4ZGC4xPh/Z9LpHvd4d8mkWE5m3
	xNtFk+BXwWalbVTmw1xsSKo3HnniEwxdwY2vR9orPQ1okYZQrBMDz/4ug2ZV/H0oQa3mKym00N/
	QlqxrWhohe1gPZUWFddGubCn6zLNkIRMX28iLe+pyW57nrWJkFMxCJ2w0p+Gf2kd4bz3CBNinaA
	rz3nwiQqWHGcJ+Rn5BaI5JCqrMBboFmwD+hiOk4drO7uEpHWyucBnQ1MF1rW02EfCQmUztAxAJe
	z8sKDRrRgj4pPrJAaaL62/D6yb2vLof4608Du/3S0UPMXnAs3o8nP3vdn0Du/NkzFzmQ0YOfezO
	xeiCzrm+5fm6XXA5uzVhO2XGhG0YCovcUFJHKT02d3jgqdUG/dXSCMc0rwZtK1AlhoAuoi7CLVT
	EfedUU9KWsUsaW8FojmtXpLdz/hWEh8eELNQiu8F+CzorobWHO+vfvoO55qBDiFajJnjAgSwFPm
	aBtGcmNl5A5bD+Ijn19eole5hYfzmlU0bbCTHkchfmDgnsNj/fKn3VsEw1zKJztP2P7NXxLUoRJ
	qJ0aPTmCWo7igv/LMDX7ajE3pBurcNzo49ZWvOXdPESeP8S5bswHY5XulfePUQkF4EOtErmXmzv
	wTbOl8x/zyxC+SnWeD1adF5lyz1FFpkSrR+1CuMnFpI4dFB3R37dTZwafhaFvV7Nlo3Res//c6s
	8271M=
X-Received: by 2002:a05:6870:c048:10b0:522:4d31:ff4f with SMTP id 586e51a60fabf-5224d324a55mr13596110fac.39.1798646434416;
        Wed, 30 Dec 2026 08:00:34 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:55::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-51b830ac7casm19937816fac.0.2026.12.30.08.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:00:34 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	kkd@meta.com,
	kernel-team@meta.com,
	Tamir Duberstein <tamird@kernel.org>,
	Xu Kuohai <xukuohai@huaweicloud.com>
Subject: [PATCH bpf-next v3 00/10] Ring Buffer Record API
Date: Wed, 30 Dec 2026 17:00:21 +0100
Message-ID: <cover.1798645332.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6900; h=from:subject:message-id; bh=yI8FJv1G+MCk1/80GZbaDc79TAFnr6SuRPI5oHrI/0A=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIdtULeR93kNGcS0xwdLuvYq3W5IlLjYmc1UvMmNvcUh3e9mn ubujlIVBjItBVkyRpeT/PibjE5W/A22XccPMYWUCGcLAxSkAE/HrYfifM01lxeZKaS0+M11XliLDRl /D1a9kz89/POGOtWB+xbxvjAzvQy14EqX4+sL91dd/+Oe3LPXoVUWdqf+SDc9PrdecE8AAAA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently, libbpf can only consume a BPF ring buffer through a sample callback,
e.g. via ring_buffer__poll() or ring__consume(). This series adds an API that
returns records to the caller one by one instead.

It is needed for overwritable ring buffers (BPF_F_RB_OVERWRITE). There, the
kernel doesn't wait for the consumer and overwrites the oldest records when the
ring buffer is full, so a record can be overwritten while it is being read,
which callback-based consumption cannot handle safely.

The API works for regular ring buffers too, e.g. to process a number of records
before consuming them, or to consume a ring buffer from the application's own
event loop without a ring_buffer manager.

API
===

  struct ring_rec {
	const void *data;
	unsigned long pos;
	__u32 len;
  };

  const struct ring_rec *ring__next(struct ring *r);
  int ring__release(struct ring *r);
  void ring__rewind(struct ring *r);
  bool ring__invalidated(const struct ring *r);

  struct ring *ring__new(int map_fd, const struct ring_opts *opts);
  void ring__free(struct ring *r);

  int ring_buffer__wait(struct ring_buffer *rb, int timeout_ms);

ring__next() returns the next record without consuming it, or NULL if there is
nothing to consume (or on error, with errno set). ring__release() consumes all
records returned since the last release or rewind. It returns 1 if the next
record is already committed: the kernel sends no wakeup for that record, so the
caller has to call ring__next() again instead of waiting. In overwrite mode it
also returns 1 if the producer has lapped the consumer. ring__rewind() rewinds
to the first unreleased record, so that ring__next() returns the same records
again.

ring__invalidated() is for overwritable ring buffers. It returns true if the
record last returned by ring__next() may have been overwritten. The caller has
to copy record data first, and use the copy only if ring__invalidated() returns
false afterwards.

ring__new() and ring__free() create and free a ring without a ring_buffer
manager. ring_buffer__wait() waits for data in any ring managed by a
ring_buffer without consuming it, regardless of whether the rings have
callbacks.

ring__next() and ring__release() fail with EINVAL on a ring that has a sample
callback. They are not supported by 32-bit libbpf, where they fail with
EOPNOTSUPP.

Usage
=====

Wait with the ring_buffer manager:

	rb = ring_buffer__new(map_fd, NULL, NULL, NULL);
	r = ring_buffer__ring(rb, 0);

	while (ring_buffer__wait(rb, -1) >= 0) {
		do {
			while ((rec = ring__next(r)))
				handle(rec->data, rec->len);
		} while (ring__release(r) > 0);
	}

Wait in the application's event loop:

	r = ring__new(map_fd, NULL);
	epoll_ctl(epfd, EPOLL_CTL_ADD, ring__map_fd(r), &ev);
	for (;;) {
		epoll_wait(epfd, &ev, 1, -1);
		do {
			while ((rec = ring__next(r)))
				handle(rec->data, rec->len);
		} while (ring__release(r) > 0);
	}

Consume an overwritable ring buffer:

	do {
		while ((rec = ring__next(r))) {
			memcpy(copy, rec->data, rec->len);
			if (ring__invalidated(r))
				continue;
			handle(copy, rec->len);
		}
	} while (ring__release(r) > 0);

Dump an overwritable ring buffer without consuming it:

	while ((rec = ring__next(r))) {
		memcpy(copy, rec->data, rec->len);
		if (!ring__invalidated(r))
			dump(copy, rec->len);
	}
	ring__rewind(r);

Patches
=======

Patches 1-2 are kernel fixes for overwrite mode; they don't depend on the rest
of the series. Patch 3 documents overwrite mode. Patches 4-9 are the libbpf
changes and patch 10 adds the selftests.

Changelog:
----------
v2 -> v3
v2: https://lore.kernel.org/all/cover.1797349889.git.memxor@gmail.com/

 * Fail ring__next() and ring__release() with EOPNOTSUPP on 32-bit libbpf, and
   drop the kernel BTF lookup: finding overwrite_pos doesn't help when a 32-bit
   libbpf accesses only half of each position on a 64-bit kernel. (Tamir)
 * Move smp_rmb() from ringbuf_pos_valid() to ring__invalidated(). (Xu)
 * Ask for acquire loads of the positions in ringbuf.rst. (Xu, Sashiko)
 * Document that a ring reported by ring_buffer__wait() can have no record to
   return, and how ring__rewind() behaves in overwrite mode. (Tamir)
 * Drop the overwrite race test.
 * Wait for the wakeups of both rings in the manager test. (Sashiko)
 * Reload producer_pos after ring__rewind(), in case another ring for the same
   map moved the consumer position.

v1 -> v2
v1: https://lore.kernel.org/all/cover.1795467315.git.memxor@gmail.com/

 * Make ring__invalidated() check the record last returned by ring__next(), not
   the first one returned since the last release or rewind. (Sashiko)
 * Let a 32-bit libbpf find overwrite_pos using kernel BTF so it can consume
   overwritable ring buffers. (Andrii)
 * Load overwrite_pos before producer_pos in ring__avail_data_size(), like the
   kernel does. (Sashiko)
 * Don't validate the ring in ring__rewind(), and call ring_buffer__wait() from
   ring_buffer__poll(). (Tamir)
 * Clarify overwrite mode in ringbuf.rst: reservation failure, load ordering,
   busy and discard bits, and per-header checks. (BPF CI)
 * Check record lengths in the overwrite tests, use READ_ONCE()/WRITE_ONCE() for
   the producer stop flag, and check the producer thread's result. (Tamir)
 * Answer Xu's consumer wake up query in patch 2's log.
 * Rename the series and selftest; v1 was "Ring Buffer Iterator API".
 * Collect tags.
 * Other misc changes and rewordings.

Kumar Kartikeya Dwivedi (10):
  bpf: Order record data after the producer position in overwrite mode
  bpf: Keep an overwritable ring buffer readable while it is overwritten
  bpf, docs: Document the overwrite mode of BPF ring buffer
  libbpf: Account for the overwrite position in ring__avail_data_size()
  libbpf: Add a record API for consuming BPF ring buffers
  libbpf: Add ring_buffer__wait()
  libbpf: Support overwritable ring buffers in the record API
  libbpf: Split ring setup out of ring_buffer__add()
  libbpf: Add ring__new() and ring__free()
  selftests/bpf: Add tests for the ring buffer record API

 Documentation/bpf/ringbuf.rst                 |  48 +-
 kernel/bpf/ringbuf.c                          |  26 +-
 tools/lib/bpf/libbpf.h                        | 150 +++++-
 tools/lib/bpf/libbpf.map                      |   7 +
 tools/lib/bpf/ringbuf.c                       | 350 ++++++++++--
 .../selftests/bpf/prog_tests/ringbuf_rec.c    | 509 ++++++++++++++++++
 .../selftests/bpf/progs/test_ringbuf_rec.c    |  64 +++
 7 files changed, 1104 insertions(+), 50 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/ringbuf_rec.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_ringbuf_rec.c


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.1-Meta

