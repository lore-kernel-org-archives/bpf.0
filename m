Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834328;
	b=YM5/pSX2cgnbzbb8DbGXfzAqF/WGiSs80oDoZd+sdaxFz7ZfJbdtaub/pynp+QcR5KuE
	 JMre3TnvXR8Ht5s2hYEQ2njDHazlY2caplHBoSKxV9xHZnHtVk5pdxDROj1UQ1ILn01Ks
	 yBn6j931jCcKcvEsqpA2Mzq5R69cP7xcxlrmhsodyF88uctdBoGSssKdoDKaeH8Sebx9j
	 3de7b2J/oh1dvtaabbd1EU/0Ns0C7qsy6b2awGsrkwQeSgXmBoJ8o1V5Fco5wmnvyTD9y
	 cefhCD8XCMzM4Q33HFKaDQ/y0jthHqHD/IOBxr5Moe49AD4xDEFvSO+gIedbiO/aaqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=2ELZzUYMcAP731W2G6Aj3Jc+uNa6mWTc5hBSlnZxpaE=;
	b=esto+cVcwmgS4/qNSL66y8v/5sNE3hwKMsHEr8GhSt3Xq1MgbQEenGg2R6QC3fpm9Lhp
	 gyLxaeGH5TDipabv4OH4g1S8xSp7dHfZ+m8TZHw7rOltBmFRvvcyjcUGQqehcjxwpRIkb
	 VzNvnNQdbiie0NEyWR35PwLVPiXsz1z6IR+ayLeryrkX4+NIV2fo9Rk4SY57QF/XQCj4W
	 2iZtEpL5nVTA3jbqRH1+BNFwbTSDpwGKnM7feQ+VybrqlKwp5jj79j0urXts5Ipa+ZCZr
	 qTxiX/h6NwhNqEedelnrYMlRYxw4Ng0RMpzImn5PObZJUWCBNk+KcKhJXlF1JDA2MJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ow9AzVpH;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE47606FA52
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 16:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE47606FA52
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ow9AzVpH
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1655b89d2so714655a12.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 08:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834327; x=1797439127; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ELZzUYMcAP731W2G6Aj3Jc+uNa6mWTc5hBSlnZxpaE=;
        b=ow9AzVpHxF2MsY8PuBHQeFRMQMS+h6dwHBNFeF+lI5ElMqgewSdl364NYUM5SVnGhb
         xVpCUzEU97RoBdcOBIOvZ+NU9sQdq2PjQCdHIV+MckcLdCxkgyTsRzugw5JU6R/GSzP3
         CVsUnFlLE5aKUkoTBPxSkqSwrt0uRjZNanUllynQTioqX8X93lP6Htj0HNGANqezoe42
         Xg/ZVUMgZQWJAA1LwMl1QxWboQfhMSiK6gF8EpuLu5DdKZrLAdbo3j7poPDqpWUrNWyw
         gB4mh6nheoeo4v/OVbuEqZU3VBHCsqBzHXKmStlg32v23QmlRMhThx9UeKkpsMqEpg3i
         rfhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834327; x=1797439127;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ELZzUYMcAP731W2G6Aj3Jc+uNa6mWTc5hBSlnZxpaE=;
        b=JYrbf6WN3747Pw7zikMCUzCrqUhLM4T4KR5DfFYQJtCUukTYXOeRXB8hGER/SBCfKG
         0lZGjJs5Wu8yl5lwSvB0WwmtIKUO/oxaZypNoXwK5SI/1sEMGBz0GZsBUT1tMrgRYkF8
         9zb53HQ4sjZ05bWxwDuVF/2/t5Ibt3fnl6GRH2amCfj6VI/BPJV4WmXBRQ8i/LWcj3f5
         8ipZcXilSz9aHAPFsGtRJjjq5o8NKUSUAb4GvBFs2auB3VaY4UV6Lgs87e9ECVJ4fGBc
         2Nw/CAfAsjHF6bIUhBnFopYv9RvJD68wjVYj8xdDgoFZBvrktfq8uZR560NQ04QR3/YR
         CxSQ==
X-Forwarded-Encrypted: i=1; AL+hErFrlMmNMY+/KrGsZLM4zpWkwTzLH9WqhEfTvJWoTwX3wgkG1pvGAGZA1mXco+e9G+lAC6Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9usOzQS6kDG9KzUF23IVYZgKkhy5Br9AZ99ji3+tSyAjxIVxcf
	UNug8g6N+5KIGkleKDatFD3fbUHa29ctd/2fMs8H4TG7XAdkdpk2txCySBjiINoUxRN41DS39+k
	vBdGzCJ5qXmZgAk1eWV2P3w==
X-Received: from pghv12.prod.google.com ([2002:a63:f20c:0:b0:ce1:5aba:2380])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:1527:b0:41d:7e9f:6d7e with SMTP id adf61e73a8af0-41d7e9f6eafmr461166637.88.1796834327126;
 Wed, 09 Dec 2026 08:38:47 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:28 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-9-jthoughton@google.com>
Subject: [PATCH v3 8/9] uaccess: Refuse and warn on more user accesses without
 an mm
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"

Several generic user access paths don't go through the copy helpers
that the previous patch made check for a NULL current->mm. Add the
uaccess_without_mm() check to them as well, so that they warn and fail
without attempting the access:

 - strnlen_user().
 - check_zeroed_user().
 - The iov_iter user copy routines that call into architecture-specific
   helpers: copy_to_user_iter_mc() (copy_mc_to_user()),
   copy_from_user_iter_nocache() (copy_from_user_inatomic_nontemporal()),
   copy_from_user_iter_flushcache() (copy_from_user_flushcache()) and
   zero_to_user_iter() (clear_user()).

Like the previous patch, these are all paths that do a whole copy or
string operation, where the check's cost is negligible.

Only check for a NULL mm here rather than using uaccess_should_fail(),
so as not to start injecting failures in these paths.

Paths implemented entirely by architectures, e.g. get_user(),
put_user() and clear_user(), and direct users of user_access_begin() or
masked user access, are still not covered.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 lib/iov_iter.c     | 8 ++++++++
 lib/strnlen_user.c | 3 +++
 lib/usercopy.c     | 3 +++
 3 files changed, 14 insertions(+)

diff --git a/lib/iov_iter.c b/lib/iov_iter.c
index 61055cce3f42..1738abf9a613 100644
--- a/lib/iov_iter.c
+++ b/lib/iov_iter.c
@@ -204,6 +204,8 @@ static __always_inline
 size_t copy_to_user_iter_mc(void __user *iter_to, size_t progress,
 			    size_t len, void *from, void *priv2)
 {
+	if (uaccess_without_mm())
+		return len;
 	if (access_ok(iter_to, len)) {
 		from += progress;
 		instrument_copy_to_user(iter_to, from, len);
@@ -277,6 +279,8 @@ static __always_inline
 size_t copy_from_user_iter_nocache(void __user *iter_from, size_t progress,
 				   size_t len, void *to, void *priv2)
 {
+	if (uaccess_without_mm())
+		return len;
 	return copy_from_user_inatomic_nontemporal(to + progress, iter_from, len);
 }
 
@@ -296,6 +300,8 @@ static __always_inline
 size_t copy_from_user_iter_flushcache(void __user *iter_from, size_t progress,
 				      size_t len, void *to, void *priv2)
 {
+	if (uaccess_without_mm())
+		return len;
 	return copy_from_user_flushcache(to + progress, iter_from, len);
 }
 
@@ -451,6 +457,8 @@ static __always_inline
 size_t zero_to_user_iter(void __user *iter_to, size_t progress,
 			 size_t len, void *priv, void *priv2)
 {
+	if (uaccess_without_mm())
+		return len;
 	return clear_user(iter_to, len);
 }
 
diff --git a/lib/strnlen_user.c b/lib/strnlen_user.c
index 4a6574b67f82..45709798eb8f 100644
--- a/lib/strnlen_user.c
+++ b/lib/strnlen_user.c
@@ -96,6 +96,9 @@ long strnlen_user(const char __user *str, long count)
 	if (unlikely(count <= 0))
 		return 0;
 
+	if (uaccess_without_mm())
+		return 0;
+
 	if (can_do_masked_user_access()) {
 		long retval;
 
diff --git a/lib/usercopy.c b/lib/usercopy.c
index e2f0bf104a59..9146c729c47a 100644
--- a/lib/usercopy.c
+++ b/lib/usercopy.c
@@ -48,6 +48,9 @@ int check_zeroed_user(const void __user *from, size_t size)
 	if (unlikely(size == 0))
 		return 1;
 
+	if (uaccess_without_mm())
+		return -EFAULT;
+
 	from -= align;
 	size += align;
 
-- 
2.56.1.987.g2ec0ab4260-goog

