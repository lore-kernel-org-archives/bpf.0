Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527233;
	b=09ByYlCeGF09xlRSzPq6GdIz0Cks1C0mER5g/DenXVmNYi9V2zZOS3sFuQdJOHNluaDH
	 tktA90mD+UFUqo48TdyDBu/B/5WN9d9VGXVeGFm49G+kK3pJFLP89B6k+r5NPTR+P4DeW
	 IY43WBELCjDuIleHskURRHE1E4NPaDn+dlwV4+GZiEadDBXlNUfBKJ7WpmC9GOUlRyHBd
	 IP5/QAq6uLYhdgamcG1j9F0NaNJJyNazUaRuH41YbljMNFqz+abFY07fHSlIjiMRjgQ8g
	 FHzOyvIza1MbeMQoI5IAIEeJH3uH9ETxYI78mAEw9CN0ALX4REP3rZBoi//q1dlJQBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=ZeqaJn7AdNcV4wXSQeSW6U5ziNOjjrOOLFs0UchkB/4=;
	b=sxfPUfhHgr4LGHR/4Nsg9yxdQTvBCzmTqGggMQn7srmdIjiCG2tgBGzvaR72ToRhJo+W
	 6YvIyYANI54E9a/JMho/0+LGULESiD712Fppwu0z0cBv5QuVV7cVzTYdKsh7WSyWPu9lq
	 xv0RRBzSjgB9bSNgJ6Fowa/EOyblZbQTP5kfKaUjIozqVV6bzYLuZHcDBTJjw268rlduH
	 gEyd9CNIRH2AocdD9eIxT/dB0wLQl443ofEes3pjm8OIlJHD65CdXTGO3pAr0SVxYgCT9
	 qGdCcHuZnfm+7WOiA8w1/nuRjYt46ybi/iJBDvlJUgcEaPseevwFSLxtZzqZtLuW9fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jm+oxsCo;
	arc=none smtp.remote-ip=74.125.230.138
Received: from mail-qv2-f10.google.com (mail-qv2-f10.google.com [74.125.230.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D571606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D571606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jm+oxsCo
Received: by mail-qv2-f10.google.com with SMTP id 6a1803df08f44-923e770686bso5007606d6.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527232; x=1798132032; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZeqaJn7AdNcV4wXSQeSW6U5ziNOjjrOOLFs0UchkB/4=;
        b=Jm+oxsCoznSEuONp/a19FmF2JPbu8sotY9EAGhzULYBRPMAes5Sx2pGVEHqYA6DL6F
         7u4euHXqpwN/Vova/v7JLzwxFS986jF954hxBY6t9AtVy2vkPG6omoWAG05NsVgJJ4zz
         udb6YQD//qLoSLNNVj1xRMsIMXtKq+mRvjY8ZlsKcmcp7KQ/OEHYAX1+7metWEr+x9jD
         N2ALiwcIeSRPH9oIL1pCVaVF3HEs70mExsVWjEy5XD6NkUVa0C0dfos+Uc1bOuTX0ZlB
         LcQrRzXDz57FSq9LdTvh+QgvnWPNjCQO6yG6ca9+DgFlszrXHgb8xFsOKqttLrXpmoob
         rf0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527232; x=1798132032;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZeqaJn7AdNcV4wXSQeSW6U5ziNOjjrOOLFs0UchkB/4=;
        b=srFu9gLAE0hSKSdKi0NAmOO1C+9bj1FYH7ROjpLVZzPjdrQcwAc1xSKn7LvTI5lAs0
         4ynkeMRhdJJpRGVJyeYFZ2j6YUSNvAwfy6m8Dqx/WFLd+ory0KAlR6SmZgiu6zBzO8rl
         xheOc4h+XdzS1sdBBNQnba0tqGV4wCVLWIScf/N6vCrCjtoNVa7X6cSFuWG/P5eSUuXn
         2p0A0Fh+54dUJBVnoEo1DUWErODfMIDKTzgR1x7x0SFVTn+aEWub5rUkP9lTZ2OLBlNd
         68tW+5v91IEqJEBffHXE0Zc9SHT4eZc5hlE03tU+PhAa+0yL/tw0iMhuVQMcJYE8LhN0
         6Zwg==
X-Gm-Message-State: AB4q+uHcuKmUGEyChygDWlKooGUxJniNSpEGNxjMBsL9oFC15TdtfcgV
	4ZTdkASEXRo1AjAeSA06cy2V8dkJn+qIi5AsjXrG+2WCSRbxB5+bQdwHETVI8D9NHUs=
X-Gm-Gg: AZFdTZdTsZ7RuFQMkSDG2HkZR+YBVKzaBEF5N9fHM8unVuvjw8wwiHVQsiEkVy67sIx
	NSBRgeU/qasduS47OfvzL9q7BV7mALSUeef6s1HV1T89fHNvqZHpxaAz9LNAX2S4ORtXQxibVbX
	k4ZmKMY9HGvTI63vqxS2H9aYXSpxxr4FRxTT9pnryu7nNHbcZ/rx3iE1kd2Ts9Tff9h+L8cbzY1
	1aaPTIoBp0Upe+udberEZkurCgGio25QPRVp1Wo3r7CHymQyPHBhkLmCxkDnAOLW3kGvIRRkAcJ
	HZ/eaRVPvRyWUuAZiEoYvepcUJHJCON0x4V7dTg+vao9uKhGXkd90dtZP332NRX2+zAoUBga1a3
	oz2QuqAQgjkmbhjsP8JkmQbKEM362DSHmg3umJpTIF7a1gXZpfaYBpAYoDLjZiDRJcD4oo4teN/
	Gs8ANk+VmuZ2ebQNLf8WpWGJp5xv001pzz8v5BH2qyKOKQ+d8WlWtByQjAloNzR2JaKW/7i0UtF
	GKH3BfNt5W7lxkulZjXkg6+liEJA606OBT6sRLyF+RD3IelXvgEUMRpwpl+ymwO6UZHs6xGvidV
	K0qIFfQ0PABgP5CKuvD6ZBe7AwjNOY51IngeT+VdLnvBdj7GckL2VuWrRS8k9/kXFBbBzU0dzio
	mbOkDQbyG1HvXH+rkpUQGvsJrVTcVGeX77gpvxkEQwiRoXUyt0HylbkJIYA==
X-Received: by 2002:a05:6214:19ee:b0:921:db6f:6983 with SMTP id 6a1803df08f44-924534e401fmr45310386d6.38.1797527231831;
        Thu, 17 Dec 2026 09:07:11 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:45::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9244087e2afsm33599896d6.19.2026.12.17.09.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:11 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 16/36] bpf: Pass the kernel range and a fixed flag to arena_adjust_tree()
Date: Thu, 17 Dec 2026 18:06:18 +0100
Message-ID: <3fc1102b41945a0a35c1cef58a7c3294e0a07612.1797527075.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2066; h=from:subject:message-id; bh=W+HugYAgDQ1i9nNKQqTi+S3Tp41UZ5xAcnQEf5nqguE=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTM3If6/smv857gKTs+qlfqzn3zRJbN1jpZKDDM+35vJu 4pLqKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwES+rmJkOPsk9dNslZMJtluO87xxS1 JN4TZmrLU8/zOxJ3yZvjnrf4a/MqFvzEzXX/iwUC/8ENNk1xNTjXb6fruWI7/gcNnlQ0fduAA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

arena_adjust_tree() takes the map and the user address only to find the
raw arena's tree and to tell whether the caller asked for a fixed range.
Pass the arena_base and a bool instead, and rename page_cnt and pgoff to
count and first, so that the function also works on a range tree whose
entries are not user page offsets. No functional change.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/arena.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index dbf3d79720a0..b9d5fb9cfa44 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -889,25 +889,25 @@ static u64 clear_lo32(u64 val)
 	return val & ~(u64)~0U;
 }
 
-static int arena_adjust_tree(struct bpf_arena *arena, long uaddr, long page_cnt, long *pgoff)
+static int arena_adjust_tree(struct arena_base *base, bool fixed, long count, long *first)
 {
 	int ret;
 
 	/* Special case where user is requesting specific range. */
-	if (uaddr) {
-		ret = is_range_tree_set(&arena->raw.rt, *pgoff, page_cnt);
+	if (fixed) {
+		ret = is_range_tree_set(&base->rt, *first, count);
 		if (ret)
 			return ret;
-		return range_tree_clear(&arena->raw.rt, *pgoff, page_cnt);
+		return range_tree_clear(&base->rt, *first, count);
 	}
 
-	ret = range_tree_find(&arena->raw.rt, page_cnt);
+	ret = range_tree_find(&base->rt, count);
 	if (ret < 0)
 		return ret;
 
-	*pgoff = ret;
+	*first = ret;
 
-	return range_tree_clear(&arena->raw.rt, *pgoff, page_cnt);
+	return range_tree_clear(&base->rt, *first, count);
 }
 
 /*
@@ -960,7 +960,7 @@ static long arena_alloc_pages(struct bpf_arena *arena, long uaddr, long page_cnt
 	if (raw_res_spin_lock_irqsave(&arena->raw.spinlock, flags))
 		goto out_free_pages;
 
-	ret = arena_adjust_tree(arena, uaddr, page_cnt, &pgoff);
+	ret = arena_adjust_tree(&arena->raw, uaddr != 0, page_cnt, &pgoff);
 	if (ret) {
 		raw_res_spin_unlock_irqrestore(&arena->raw.spinlock, flags);
 		goto out_free_pages;
-- 
2.53.1-Meta

