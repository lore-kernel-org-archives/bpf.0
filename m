Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349948;
	b=NghI2H/O3l+O5bXYij0YRzSDpzDsYCdGJKJn0XdkGFGKDcws86THXH17aMjnVKmuNW5f
	 GY1wf/3Lc8vvJfdimXBklz3of6/tIYUpAto0b5rFHi52m6lNVg+6u6jKR6FbIIa8ThADW
	 9i1I7WlF/Cbik8N2k1Gj6VU/HNAwXz5IoyTPtQgTX5LRDeV0MHmxWXaL47brw/KF1FMc7
	 2ASaG+MAAz2GB8Osq0rQF+lf4cMNxBnnKW+cKgBZjNUGux8YiV+CpIXbvOi1fDo5Zw2rd
	 iGwJTrw+wgDiQBIZfsA16lrNwEdRJ7YuXvcZInZ1B0RW1QOPsJm9izitwCsemr/TEmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=BgTbRJw6Y0mR1SQ3L4X8LkjB8H5yArLO3sAGVud+/88=;
	b=sbYTqYTZAVk0r5KeMtjrSi4TI6FwucqDGP5xZSvq1yH0kjzPAgzdmn4i8VdoECEV3S2A
	 j1WOlLxqnfFoaqrI6NAgQWIVWtq8ABPthvKfVk9HkEJW+0oUKHG0f8cY74b2/U55IoLR6
	 3DAG55XcO8Nci88pkur2fFtT7+Fe7+FndGbM8ONvVwwzgc+P3/sNpuYus3XlGj4GQDRW8
	 sx2M9XDC6oxCMzRaMPNUbADPj74mW903dVIopk1fgDns3BGE/62mv8XC7JDmcUXAsHbxo
	 tyspVDGEWvd1X8JLKiTciftwo56l440lTLQx9zZOGjllRnw9EPtDT8NxTKpbUqulj9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5qSCC4B;
	arc=none smtp.remote-ip=74.125.230.135
Received: from mail-qv2-f7.google.com (mail-qv2-f7.google.com [74.125.230.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794CC606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 794CC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5qSCC4B
Received: by mail-qv2-f7.google.com with SMTP id 6a1803df08f44-921df1a71d5so4648116d6.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 07:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349946; x=1797954746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BgTbRJw6Y0mR1SQ3L4X8LkjB8H5yArLO3sAGVud+/88=;
        b=G5qSCC4BDcyPwTXUsEoB6gkVHEPV5X2bY6HG7R/GaW5xM8WJmeUcrsyJlCOj5QgrPV
         xMlrarpA2mAqrXZwXCQ+97NnCem/aU0dr0T1QwrkhQbkc2U3Q/EJD2VF/A056rmO8JW0
         SKDYDrggA92c+aO6yvcuRbvhhGNLOMEzmfU2VmX7dCJjmJo+RhFNnweNaDLv1Gzm0vpQ
         gFuFFB4PlAe3H6LrI8SfIb4xRZUdfx3US+GA7RnvNANoRDzRcJ8ufPncRXJb7HN9ihY1
         dBmnXfvGrCHtFV8wHGnJjT28sa25h9OBHNjmrutr7NC0Kvf92Dnh3Up7jFtROXkfL/nm
         E4EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349946; x=1797954746;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BgTbRJw6Y0mR1SQ3L4X8LkjB8H5yArLO3sAGVud+/88=;
        b=qk4heR8a+F+u+i3Z2B6uo3n63gmoAdw7aBn7aixMSPuqXFRZXkjuFT0ihYEYxmLiIo
         KQj6qv9PkmXpgw/Wjg47RgjXcaReCmYWVqPTo3XIu6dai4/19XmeUsWlnC3qImsJmVCz
         8iUJzim90IP9PIPUTWEV+cjKfNxVko2Vv80/wRJFb8WD0/GnffVpAZCkLTMkXdqaE6Fj
         WmclZXLpFZkmpJwSoPfbSqWQSJRiXCyLI12WPptMZqYdTa6rybAreWROoXktshFW48nw
         f2dy9NQqDy0HWLIrRN1/0OpzjlEzBMIDlsIl2bGvpEXToenpiijwVmEB7ygkButHRM+A
         cLaw==
X-Gm-Message-State: AB4q+uGvcXa9mTBJ11lRGhcyGN0JcoCBlnXVyrlmjwUuqAtK75pSKn4q
	XaXaUbGVrAbEWRKjKuqzXQsr2+Xp5gI9DSB45wpUQt0jNeHV09Xs7u1PllJawm0rIhY=
X-Gm-Gg: AZFdTZd57aLcD9VfYX8VtHyWtNj+R/8LchdpVz3Sdhzekz2gA0fDUT+drJjR0SvDP+H
	FN1m7M3f+aOyXMj2RYgx0pAdLH1LfrAInxDOnEBg9RvhcsWfbEyeyLEWqncYawTIUjk5Bl1QG/p
	9mRFuitRbcQg7m8yzUCcsVXH2WGZ+qyKZdFbancGTdPQe73RvDrlE9+zEnr7unb82nVzyBkQrnW
	xrz5K5cBpGRQACXgTfHdabbFaEiQDjRwe0MCMGpP0fyO6sccgzGxFUeIrzSy0PfwAYAXkvZBoh7
	UzUu79LlMgo7cIrXf7qgMg6eJl09+yjqpejOc8iYhWJ0Roc/qM0weFtNEoBVWCwcejvadidHkc8
	ZwopSOpyMFgZ1soTLuDacP7HfXaKdySxH0wNS1mQmzjC4u4QdysolhHT7/zuhg5/+voJENWEXys
	X2oi5N9482oN0QCQIyZ6FsA/87Po0I0s1SV1tyUdJ51JWJ8Dl7AvmWdfVgkMPzoR3G5cqX682CZ
	YbDFeCFBHy48ykyO7z2zLNFmhDqZTvQzgnu3PndRiQNXvPxbFbzXmNrObkkK/BnD0lEmBP4gu4c
	fvxq4rGBwCQIS4Jsln8AhfABhRIByhnzp2PoqDDC9YgvtN9M3MpMypPtK8Mu1WQBaKgFFe93Izt
	ZUUyFFnaHRM6AZgbjAcWUasxNtUnJUY8nH0JV4KkkGthZ4CreYbtKzRgAkw==
X-Received: by 2002:ad4:5cce:0:b0:923:c6dc:a72b with SMTP id 6a1803df08f44-923fc038f11mr189756026d6.23.1797349946280;
        Tue, 15 Dec 2026 07:52:26 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:21::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92426a5813esm13223176d6.38.2026.12.15.07.52.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:52:25 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Tamir Duberstein <tamird@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com,
	Xu Kuohai <xukuohai@huaweicloud.com>
Subject: [PATCH bpf-next v2 03/10] bpf, docs: Document the overwrite mode of BPF ring buffer
Date: Tue, 15 Dec 2026 16:52:11 +0100
Message-ID: <145a37c329ca6ba95db2ed52058e435a96751208.1797349889.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797349889.git.memxor@gmail.com>
References: <cover.1797349889.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4262; h=from:subject:message-id; bh=Z+soJLQeVqXgXmn3+37gb8+CdsgzQ5JD/QPeqlkzk60=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVsxiSkykMXJo8TocuNCbv6j3+/f3VS296hqxtX0hz/PTNTf 2n6to5SFQYyLQVZMkaXk/z4m4xOVvwNtl3HDzGFlAhnCwMUpABOZFcLwz3jBN37d82vi9rwubzXyUp 18RPaBUHfNw6nLzj6erdJ3LZ2R4Zf3ebeJSvXn/6TvKn9bEpOyQ+RYa3iXU8wJ7hecO/YX8gIA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Describe what BPF_F_RB_OVERWRITE does, where the overwrite position is in
the producer page, and how a consumer has to read records that the producer
can overwrite at any time. Consumers that don't use libbpf need this. Also
list BPF_RB_OVERWRITE_POS for bpf_ringbuf_query().

Reviewed-by: Tamir Duberstein <tamird@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 Documentation/bpf/ringbuf.rst | 46 ++++++++++++++++++++++++++++++++---
 1 file changed, 43 insertions(+), 3 deletions(-)

diff --git a/Documentation/bpf/ringbuf.rst b/Documentation/bpf/ringbuf.rst
index a99cd05d79d4..07492d6971ab 100644
--- a/Documentation/bpf/ringbuf.rst
+++ b/Documentation/bpf/ringbuf.rst
@@ -120,12 +120,14 @@ reference-tracking logic, similar to socket ref-tracking. It is thus
 impossible to reserve a record, but forget to submit (or discard) it.
 
 ``bpf_ringbuf_query()`` helper allows to query various properties of ring
-buffer.  Currently 4 are supported:
+buffer.  The following are supported:
 
-- ``BPF_RB_AVAIL_DATA`` returns amount of unconsumed data in ring buffer;
-- ``BPF_RB_RING_SIZE`` returns the size of ring buffer;
+- ``BPF_RB_AVAIL_DATA`` returns amount of unconsumed data in ring buffer.
+- ``BPF_RB_RING_SIZE`` returns the size of ring buffer.
 - ``BPF_RB_CONS_POS``/``BPF_RB_PROD_POS`` returns current logical position
   of consumer/producer, respectively.
+- ``BPF_RB_OVERWRITE_POS`` returns the logical position of the oldest record
+  that has not been overwritten yet (see `Overwrite mode`_).
 
 Returned values are momentarily snapshots of ring buffer state and could be
 off by the time helper returns, so this should be used only for
@@ -204,3 +206,41 @@ buffer. For extreme cases, when BPF program wants more manual control of
 notifications, commit/discard/output helpers accept ``BPF_RB_NO_WAKEUP`` and
 ``BPF_RB_FORCE_WAKEUP`` flags, which give full control over notifications of
 data availability, but require extra caution and diligence in using this API.
+
+Overwrite mode
+--------------
+
+In a ring buffer created with the ``BPF_F_RB_OVERWRITE`` map flag, a reservation
+doesn't fail just because the ring buffer is full. It overwrites the oldest
+records instead, so the ring buffer always holds the most recent data. A
+reservation still fails if it would have to overwrite an uncommitted record.
+
+The read-only page mapped before the data area holds three ``unsigned long``
+counters in this order: producer position, pending position (used only by
+producers), and overwrite position. The overwrite position is the position of
+the oldest record that has not been overwritten yet. The producer updates it
+before the producer position, and it is always less than a ring buffer size
+behind the producer position.
+
+The producer doesn't wait for the consumer, so a record can be overwritten
+while it is being read. The consumer has to read first and check afterwards:
+
+1. Read the overwrite position and then the producer position. The second read
+   must not be reordered before the first one, so use a load with acquire
+   semantics or a read barrier. Start at the consumer position, or at the
+   overwrite position if the producer position is a ring buffer size or more
+   ahead of the consumer position. If the starting position equals the producer
+   position, there is nothing to read.
+2. Read the record header with acquire semantics and perform the check in
+   step 4. Use the header's length and flags only if the check passes. The busy
+   and discard bits mean the same as in a regular ring buffer.
+3. Read or copy the record data, without using it yet.
+4. Issue a read barrier and read the producer position again. If it is less
+   than a ring buffer size ahead of the record's position, everything read
+   from the record is valid. Otherwise the record may have been overwritten:
+   drop what was read and start again from step 1.
+
+Records are overwritten in order, so the data of several records read in a row
+can be checked at once: do the check in step 4 for the position of the first
+record, after reading the last one. Every header still needs its own check in
+step 2.
-- 
2.53.1-Meta

