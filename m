Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646444;
	b=seANJPkNBFWnyf0EFoivZJopUdNP/zavy3homOvsGr3+u4caMBrI2yVbXJ7cuTzV7ae4
	 O4uarDjRMfQikJPFgSMC4I2x7hvysrLwcwsb78NuxdUCNaU8u6zk3kawE/Uq0HUyYOXq0
	 PEXJPQp+iAr4S/7Y+Vm8LeO8zeYUWh7EaQIZ+CVmxYvFnWAKiy5FQJs2q2HIFV8jSV39O
	 P8nfjZ9gPQlAI1M/Z++lsvMWbwIDDRQS0s6ijiZTDeMLYpZEGBuZ/GAcBF1GAXmDMdVDO
	 d+oJyFjfcymIrzQFht3H/XjbmFaLDmc2lLuuH0HkzhRIje/0+2A+waDcxyfdfeobgRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=ZHwx5RZz8NM04lMWUpEZYKgWtH9sEuDnFMNrxLmZUAs=;
	b=TizHubxd/e/CLWODaXp9VFGk6O+hM60oLpGzcosSRewphe6hcWPRfsXph/3anYvZtd0H
	 2aj1lfGtq4eCPfOC9f0tkx9LYNoFbRai7e6uDTMCJNd+ABacFT6DnDAk890F48r4xLfeh
	 YJuW2ifCWzpWIoEkD3wNjEuUW0S6eCtkWXV9HO+wMBlelZvcFtLK5oc1EFJ7kQbu+qfph
	 8zj/1SPqkoDNxv8fuOsdO2adyC4nk16V4pIYdV3toi966HEJF3T9LDbxpK8lQ802oei/6
	 cwfhi5TbV4roXEdzmYsLWdfP43R7k69iNVy2Q0FYvAJdOFaQUJI4NWpmUnBSSYaRtsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NgrR4TpD;
	arc=none smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982B1606A684
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 16:00:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 982B1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NgrR4TpD
Received: by mail-oo2-f2.google.com with SMTP id 006d021491bc7-7325c543f66so944387eaf.0
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 08:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646442; x=1799251242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZHwx5RZz8NM04lMWUpEZYKgWtH9sEuDnFMNrxLmZUAs=;
        b=NgrR4TpD5x+WWqPXq4153KGNsUbSa0PAYIUxKpRwhCnEs6aNto/Y0/KYmzp4L/+Tem
         98niIGfiTQ5ZSxwzY/DKqcPYyz25QXxRKQjX734HgpQSFZZMCf+QibrI1KXEZmRVXtSY
         gfqXqOyp11hOGnzXqOIYUGmN2Tsv55ayMIAPV2Zr4c4p736xqS/oHPuzm3W1WWah6EER
         9SIkaRN9qv38p6La4y2ItfIATvjksc+UIoCCWQ4zCiOcLh2cDsU9hbOlih2wmQPsqWo0
         wcosl1s9vaMeB9r2KEGhVhQldewRVmjdO2hk2CS5Q70PG8cO4QhUSLII7Ev15Ea+Kzy+
         NOmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646442; x=1799251242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZHwx5RZz8NM04lMWUpEZYKgWtH9sEuDnFMNrxLmZUAs=;
        b=bBMR9HC0gNPK2vUjWEYl1jd2UfdJknj1TJ5D6dyevnzjA8MJmV7deyONziiAh+cmYl
         GQ2UP0vrtSvi14/IF9Et+9gMfbWaXlYokEU5B3NsTHv3pL8O/VYJFo4sJeKx5JU8EM5F
         UcPh07OJpLoTpw//Ytvx8ohdeFt7wy2JlACY88+BnI6IcCLr+OCj0cqHIU4PWdYr6egj
         lOdi2qD5W7++r+l+DBcZrPjV6o+slo+AvyBP1A9RGy3mgfSk/gpzUcNNJoxftNL5YP2J
         aIFnJc2emchW5vzt4KL/K17hXlHVI4oIcR93dc+wSKikijwILlKRfdYCEKs9I7p0nRfn
         Jn+g==
X-Gm-Message-State: AB4q+uHngWkHahrBk+yBjzCQweRbWZmvah6q5v5fXRuNkNBzXMwID8Fl
	RES3w4bx00DWNXWPe7VMbJnaSOfgqJAII6AXP36LpC+GEXqCtWoOHyhCTkDCUBqZ32I=
X-Gm-Gg: AZFdTZfg6ZV/E8AUKAgBAEnJo/8qj5SMiXdFgxVC9d+qCelf8jYfHwlJcVJAaDsDNW1
	wYfpKiTYFzfY0pabf0SVJjmgw4iJ5XTXHgZ3vf0pb2xk2ahJEElRynL6VRdaf9IKiJyzUEL63D5
	7maDvqCSKI9N/pOAFQvpeIhozNcS7s9lxjXAyT8SRIXut55mnlUG5TFIAZ4NLhGJh+/vO28bm1Z
	dKQBvUpr0IODgHOkGAcXb6Z/Z3uwPezXYGmEpneSOezkSsmbs7q9PcyztIEWk5dehsIh3JQp0SA
	o6cM+5P/fWl7gDMippiuqrXbKpCWoU8W5osAOH3Pq0uC1h57kTAeM8H/sk5vC43snIJ8KwQHffe
	xl2Y7Txc/7aIt9DrkJgXlZJ341vKAdvf+UzDsEko2E6wCyHxLaEYryqSQQKBNu3dl8VFiybnN9J
	/f9UfVvaqFsG3SFPq9Bj9riDwlyBC37N1VxH6O3iAaaKbfYG6HWI5XRh8vc0/zORnkW4udOv3XP
	yr3JfbUKBI3pUL02nOQzLmi5XLA/fV7UqybDucyVECiqzbZ0Is/IZRwwc38R9Q2z0iHcvWk+Kxn
	/RD/kB0HwCnY3d+uc/4+UaLxTPllkqWfxjy/IFSAbIVI0AEO26ZTHp/ORRlfRgJZS6DIUVy81Jt
	9Tp9YHZY+IOR2/No4CSymG4K4qxK+HvK9IJVjd7ocEAsH2sj+55vd9V8W9w==
X-Received: by 2002:a05:6820:f032:b0:71b:1c49:5f22 with SMTP id 006d021491bc7-73ac61a8486mr19724489eaf.42.1798646441589;
        Wed, 30 Dec 2026 08:00:41 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:1b::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-75b53e7e1ccsm3088048eaf.14.2026.12.30.08.00.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:00:41 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Tamir Duberstein <tamird@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	kkd@meta.com,
	kernel-team@meta.com,
	Xu Kuohai <xukuohai@huaweicloud.com>
Subject: [PATCH bpf-next v3 03/10] bpf, docs: Document the overwrite mode of BPF ring buffer
Date: Wed, 30 Dec 2026 17:00:24 +0100
Message-ID: <d5f3e12ea52240e90b4cdce56262419c6851a6ae.1798645332.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1798645332.git.memxor@gmail.com>
References: <cover.1798645332.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4379; h=from:subject:message-id; bh=NWBrrIpCEyZN+JIeGFG/yc/tJycZBgd27C+5+1loM9k=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIdtULfTTvxzZucslFFXSzi5JWqj2esXR7/xvXinbuGe+/Rj1 UYO/o5SFQYyLQVZMkaXk/z4m4xOVvwNtl3HDzGFlAhnCwMUpABPJ38Dwh39Oif/XJzslz/GnsQuUu2 +ckOGw8eD04xtknjBeCnmX0sjwk3GrxLnNE+dWr9p43HujpE+zi2t896SaSFO2J9uUd02uYwEA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Describe what BPF_F_RB_OVERWRITE does, where the overwrite position is in
the producer page, and how a consumer has to read records that the producer
can overwrite at any time. Consumers that don't use libbpf need this. Also
list BPF_RB_OVERWRITE_POS for bpf_ringbuf_query().

Reviewed-by: Tamir Duberstein <tamird@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 Documentation/bpf/ringbuf.rst | 48 ++++++++++++++++++++++++++++++++---
 1 file changed, 45 insertions(+), 3 deletions(-)

diff --git a/Documentation/bpf/ringbuf.rst b/Documentation/bpf/ringbuf.rst
index a99cd05d79d4..e09e04d82bf2 100644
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
@@ -204,3 +206,43 @@ buffer. For extreme cases, when BPF program wants more manual control of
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
+1. Read the overwrite position and then the producer position, both with
+   acquire semantics, so that the reads stay in this order and come before the
+   header read in step 2. Start at the consumer position, or at the overwrite
+   position if the producer position is a ring buffer size or more ahead of the
+   consumer position. If the starting position equals the producer position,
+   there is nothing to read.
+2. Read the record header with acquire semantics and perform the check in
+   step 4. Use the header's length and flags only if the check passes. The busy
+   and discard bits mean the same as in a regular ring buffer.
+3. Read or copy the record data, without using it yet.
+4. Issue a read barrier and read the producer position again, with acquire
+   semantics. If it is less than a ring buffer size ahead of the record's
+   position, everything read from the record is valid, and the next record, if
+   it starts before this producer position, can be read from step 2. Otherwise
+   the record may have been overwritten: drop what was read and start again
+   from step 1.
+
+Records are overwritten in order, so the data of several records read in a row
+can be checked at once: do the check in step 4 for the position of the first
+record, after reading the last one. Every header still needs its own check in
+step 2.
-- 
2.53.1-Meta

