Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349942;
	b=yxlrj8j0DWjop0X2lNX+FTsyWChpPHxX5bXh+ArxyMqJx8cVAKZ5KbXIUc3KFmm0wZz0
	 zPWcyPSFyCxnSEsgNLJgFbTa6cZv2niLoZuJYn/OMjV2BeqbM+3CfB9v4/pLf7QL5afLR
	 FRcM+NnoWazUb2IqmA38/ApaL4VysNeBA0BIUh7EqZNn/RHt74Ir18EQYqCiZWW6Pq1eu
	 7pexbHJIXvgjAiyIu6YumEIhI82c92eQLnDdJ5ozHLL2EmatJVADuq47T21dc/PkgocN3
	 HMPxsskSnpxKyXlp/nhD6n6aCksImOg3AqyCQ5oQuZAkPhVvVZGSvX8ZP/fE3KXclkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=XjyBPbquGjRN9VJPghuSQ0zMqPNGj1hYydLYC4IV60k=;
	b=Bd4CDl5o7M1swOyQ0sbzyCrUM2TgCbL8oW7XzvwSgAvDe4JGxgkgnmYcCC/cnHhPOwEM
	 yCux2Rbg/9iwRvpmGKw4MtMmC2jMWgWr2iTYpqlVHYTUxY8HXaOzBCjoBXJuLvR7/vmhN
	 hwVtthWNfIOoRKJMt+WIwuI3ZxQkEzxx8EoblHJHFIA3RPFu1+6nlGp3S407XQ1onVDvH
	 qCPUFBLAFe7OrBArQOCYqqtW8s3sYhWbBncBMKp1LjlngbaLolfxkckooYuyvOLbL7Ubz
	 agg5suaAnTCdzzdD+Wb0PxJB5ONtbTTQysyG2rg5FVYUkq9yz/31bCJUgxMMxR1naHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s5vw9p55;
	arc=none smtp.remote-ip=74.125.230.133
Received: from mail-qv2-f5.google.com (mail-qv2-f5.google.com [74.125.230.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA3C606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s5vw9p55
Received: by mail-qv2-f5.google.com with SMTP id 6a1803df08f44-921e3f3a1c9so5049306d6.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 07:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349941; x=1797954741; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XjyBPbquGjRN9VJPghuSQ0zMqPNGj1hYydLYC4IV60k=;
        b=s5vw9p55uGx2UAwHC5sS5dkxpO1vWEBrdgoY9Y2ModzWTsk4Y/AcT0ezrpH5vRmLMh
         C0Fg0seBQ3qzPrnyxT4fWhgnT0gzwK8qWDij0gHOsBnd3kIEKotCcKANJKJeBEjMGwJZ
         z/RRjOMz9ZJROH7pGaEhxoJxhI16znLATvXJi10D8eN+uSkwPAE4xvgrXwy+JW3JHBXE
         1y0sQuoJiE1q2vypZwzHm4uxwI5Z4s+nSJbjG7ZOX0tL5NI+dBe0PIXtHKvND5g1/9HD
         GAjJMK1vBC1v2weNRtUHZ6cnTvCdPOMD/2JVnpSGqYkxCxjQtDtCko0QV35aePELB3PQ
         XKHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349941; x=1797954741;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XjyBPbquGjRN9VJPghuSQ0zMqPNGj1hYydLYC4IV60k=;
        b=1wu6D31RqJQ5eERyIOYI+iVgCRY4e6oOAs5ukOhXjFQrMnfPQj+fnMJv75YI216sHz
         cdwDjHm2GIAA6iZCeTtmZNRkuIJktSqzHqIKiLXdnWRHp+EKUjilPsb+WaNnx3b+fZeu
         YKgTo0fcjqBIMLJgduGFg7t9ofQoaIfiWcrIW+tXtnyK2IDNfirRFUW3OZ/8w3vP6mI7
         O7thiAWI0ho5X/iLaRHXaKNDGHRGqD0iXCKQMvSoPvXvD5Fyu0qXOu/OTUPupwD+NKOP
         GsAXmuuSFAvxvH6nQMhcGqQtqUdlvRO8arswshIwP6RP0HT5Oe8ilz/9BpzwWxRP6QVa
         uPxg==
X-Gm-Message-State: AB4q+uFRs4v557qV9XiXx2UKY/1KLjAgNyqSMuskWizziyUW1GKGOYr1
	LBcUrTO9wAOACL52OMW9SgB0fI/B5S1Qow9B7e2ckEcNDdJz2nje3uJjofvfquKh
X-Gm-Gg: AZFdTZcNRsv6WpQGSB3sgNksUxPP6k/Fggn9oa0l4hOwwr7vRIdALVKKDk649/+cQX8
	SHP11OY59FpYR4bZJuQ2De1YvTcT0XFEX3u910gRFZL/+3etjrnpyl2GSSdBBGpnTwlLwN0pFKG
	Es3NgEpA+tUudbIEHGPvejjB1kI/Db52WvU4pZwkhnEismImCth5yppMj48DHEdwe24WyH+ebLO
	oW2vg+Ggn4vgIDeE1hKALcZdt71NwEN/ZqbKaEY/FZG4HrGScCMKLPXwn8mzc8p0vcAVCJGMeny
	pFMIOdC0Js9hRP7v8vVOozSCHca8x1rHHRZnXGPG253kecO6J8TFYm2fGcBJRFuOwBVez0luaCR
	xRNaDHYDriBbW489NIPxfxz2sRtej+9qE37Bdi/nhK3d31mQoOQQxw+701ptkl+3hDVRpar+0ln
	Wz+VqY2d8s+XQV1F1bov1E4ZxfLKySXwYoXYKGGZTM/v9pdY/NJYSElp15CMbb683FuZ6fpU0sO
	1/edFAXnwt3pNOo0KhkX9ucGHaqZpOa3tvHaLB4GD4s7F+VtObclsC7yHLa8D6Wd28sGh+RzJPE
	VDxu2Zn8aLCq4Wzfhpt/oof7yI53S5M9Xpf+PmT2yMP3moqywSY3j3Tz7Nw0X2nD73LkwLybFK0
	TqskXPhkwyiH51rr7wp4c8FQuIbqJ7AaR7AnD
X-Received: by 2002:a05:6214:3188:b0:921:1042:c47b with SMTP id 6a1803df08f44-923fbeb803cmr176447436d6.1.1797349941063;
        Tue, 15 Dec 2026 07:52:21 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5e::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924269d643asm13374306d6.13.2026.12.15.07.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:52:20 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com,
	Tamir Duberstein <tamird@kernel.org>,
	Xu Kuohai <xukuohai@huaweicloud.com>
Subject: [PATCH bpf-next v2 00/10] Ring Buffer Record API
Date: Tue, 15 Dec 2026 16:52:08 +0100
Message-ID: <cover.1797349889.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5984; h=from:subject:message-id; bh=/Gq2jdc6Zqg7M8T6cL7wxQTwFIEXqWle/aU75I2/msc=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVsxiUn9VInrxfcZYWcL1u+R2L/q3DL+pfP2v6yUNVRi+Lms 4PGzjlIWBjEuBlkxRZaS//uYjE9U/g60XcYNM4eVCWQIAxenAExk9h+Gv2JOKz9FhZ9bfabt7tlrk7 //X3snk/06i89vhROLvjL+3HOX4b/LPOYFvZZPlmvGa1ptYuJkqDl49K7+/T3336ZNn3XbIYMHAA==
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
callback.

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

 Documentation/bpf/ringbuf.rst                 |  46 +-
 kernel/bpf/ringbuf.c                          |  26 +-
 tools/lib/bpf/libbpf.h                        | 139 +++-
 tools/lib/bpf/libbpf.map                      |   7 +
 tools/lib/bpf/ringbuf.c                       | 385 ++++++++++--
 .../selftests/bpf/prog_tests/ringbuf_rec.c    | 592 ++++++++++++++++++
 .../selftests/bpf/progs/test_ringbuf_rec.c    |  66 ++
 7 files changed, 1211 insertions(+), 50 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/ringbuf_rec.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_ringbuf_rec.c


base-commit: 6e5c798392f3189a3e76e5cf52cb917460521052
-- 
2.53.1-Meta

