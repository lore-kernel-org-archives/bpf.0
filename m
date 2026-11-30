Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010502;
	b=aMvQ0KvYK/1ai7zBiEI6YbV/fuQXb0f2R0qVok+emHEPZA3n8bX24AUPIlzHadCHrJx2
	 hGqV9+1gz2SXoRS5pR/tgXcoJ0VUzH+CpGL3wZSUFkFIG9/pl7z+RnJtp0GZd1Pn/IRrO
	 XQ9lev27l8zjgBNElYHwlJcTGCtkw3mlK7WnePDj0y0KgMkTaPeC4rTwglB79KQI3aYkY
	 bpeceJGnwEBT8FI46tDvfsAcs6JTJtKLSgbxdYAB1MS5ENf+AO4fr2Ip6Q2hHPR1KBZ5V
	 uHNxcegXyLZVVOML/GvgUN8mtudR9bNaMCHeu5tfZHiwc/F/F7S79TGuJvZxrv5AWRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=rGWYmtEOJLBOKBaMakl1GXbCXowIH47ZSRKQ9Z/J7RE=;
	b=aYWrYIl0JsFwHi+9MJmHwF+kM9zBxThjZIAsIqpO5QDy0UaXrGyCIiECuxQhQMTklSqG
	 VQhmNvZuhaqEoxRvcYS0B8+J9rJqNJJATvcdD4sBAnufBLl+3YcQe66IHu9EpjBNoNQ/K
	 MxFe1q+fotZ6s5f6nrYRO/K5yGRoQbJz7ws3dXFzr8Eh/3qpBJcvK0k/N1Q4W4XlX/7rY
	 s/SSPaZpnqUjwJZTRdHQI7sNYvNYlIYYsvY1PmCmsYGaiX3IGzWuI192SzIJmXRrYdoxd
	 uRDRoYOSpq3MI88YdGzSP4aTUtGqcnMMYeTWk8wN12nNIlQA3oK9QUgZfa4ubb6hxaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=kR9LcDDn;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCEF606A33E
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 03:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FCEF606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=kR9LcDDn
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db6d4054eso10851168d50.1
        for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 19:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796010501; x=1796615301; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rGWYmtEOJLBOKBaMakl1GXbCXowIH47ZSRKQ9Z/J7RE=;
        b=kR9LcDDnWvmv20JHMfsw+UQMXvwfFrk905wZpsPpJmA5CeuOWdmiL97b9z2Q/lvCtC
         6AlvKNZoOG/duHKK3+57VT4Mk3L2G0waFF/lTOrv6EnhDi5RrF14jy60brIiF1EnF0kZ
         +21qPQZ7uz0FERUTfPjednsIn+ir2t6hkqeFg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010501; x=1796615301;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGWYmtEOJLBOKBaMakl1GXbCXowIH47ZSRKQ9Z/J7RE=;
        b=2isduFSpj496ER63YDCEfy5qrCyhYltOR0Cyxx5938T0o/TK6OEXPZmPL93W2yNxyF
         6EAoVhYYdHTXF3v9Vj47F7FTuTF9iebdn2alLPotXcSABEIo3R2TtvG6+VXnJs3eGaeF
         UGqBDtrjEpMSEVithTBHl9FkjxM0YadpMCKqb702wWpjeb2iU7Hk8N/s8wor2uAcXgFH
         a+awUsZuDsrBnAWLY1H8A4M8QqTBi4UiS/TfFmB4CmgIyOEDGqJ6vOaloQBq02I+apbg
         9dL9XUB7Vn409EBnEKZP0vlwsLNl9GDSJEnMHAyeoZQbkKHhwpKDAoqZhJkDiv/ZY+zm
         TWkg==
X-Forwarded-Encrypted: i=1; AL+hErHC7RBtwX9KgKYjupoXOnyjc9U5tBlxo3Tu6zy8CR76yG4KQDO8ab6bsz25YGme/Q5pIiQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zm8Yg6xXj8955QWqi1tHoQPv/qQM0bkOOIb9essS4wEV6UZBz
	6AmrMPv3Ljsb/EoE/VkAmuuLidKhr+VhdxcfAqQHAmAuyGv68BCXStPhAg0szJoYzRE=
X-Gm-Gg: AZFdTZfITHs+CqorSzfFdj/hxglYhsjnlJKS8OtVME44WSNeIA6ktKCiymM7/nt2d39
	uU6ykNUmJpQCau6yETqaXBAvIXw1sC7JYZ5wH2Gz9LIa0LTeG/NPrGoVltvIF1Z9bRVIbOZzKfg
	7aoXUXgrzIuYYaVoILUB7HJRDIvDbuIwKVLKnvdhW/vEn6IsRNV9XyNR0T65AAN9Ct8vj6J1z0i
	PMgIW3lmBd9j994lc1nj3FLAmTznGzvYjPRqG4yvxnEmCu5g/AS9GwAZ5SlPoPOG+isdRDEpPnm
	dsFNp9Jt8eO3vH7vazOD4QENMVQhfODZGKYHaebz1hDNH6KB0EWERL4Pf/5xsApFLj3Yoxp2tgM
	bLyssN2wL6hEnp9SAsHtbgswNPkqVHpKsXc0NH0Qv8Y1rkt1KAhy+4JRacUgTXMFW6biIBaGEXr
	HwNCV6l+4p+q8c0hmyLRC4THMpUGsiWQ4xTQd8i/Sk7AvDPJZq0j4Cj+Qv1/oav9t2YCMlKBPgK
	6S6IorsQbkBfrfxJ65yMptrJCg1m55gVFyV8AvZyqvjmkqZlezHh//V+SirRf908SpxRP91SGjY
	a5sNAWIb+EvfeAEj5AOvRfl19VnIxZ4kSC/08IuZsaHq7ye8elhuGzsOgzd177FrTkx+fk4N0Kd
	f+1EzUzsPivRyOveKS42mt5NE0Q5idXOVIReaQ7hwcRrAg+ybkXc/4fBlOkXuJj63IRM7tjAhRO
	vJDki68ykPgk/e5JT03S1t1Wvcyki4WHQ5D2VXU3ZryRoE0m+ocb6pYFNAyzuKA/v/eMoMnGxI0
	Lmijmn9JXPKOEW7bdEORu0=
X-Received: by 2002:a05:690e:479f:20b0:67c:1383:1d68 with SMTP id 956f58d0204a3-67df4441ebfmr8953142d50.76.1796010501540;
        Sun, 29 Nov 2026 19:48:21 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33d64a0sm15218348d50.22.2026.11.29.19.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:48:20 -0800 (PST)
Date: Sun, 29 Nov 2026 19:48:18 -0800
Message-ID: <c4733911865c6767036f495a44a0ca94703f4e48.1796009856.git.chris@chrisdown.name>
In-Reply-To: <cover.1796009856.git.chris@chrisdown.name>
References: <cover.1796009856.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 1/3] kernfs: Build paths in linear time with respect to
 depth
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Serge Hallyn <serge.hallyn@ubuntu.com>,
    Ingo Molnar <mingo@redhat.com>,
    Peter Zijlstra <peterz@infradead.org>,
    Juri Lelli <juri.lelli@redhat.com>,
    Vincent Guittot <vincent.guittot@linaro.org>,
    Dietmar Eggemann <dietmar.eggemann@arm.com>,
    Steven Rostedt <rostedt@goodmis.org>,
    Ben Segall <bsegall@google.com>,
    Mel Gorman <mgorman@suse.de>,
    Valentin Schneider <vschneid@redhat.com>,
    K Prateek Nayak <kprateek.nayak@amd.com>,
    Yonghong Song <yonghong.song@linux.dev>,
    Alexei Starovoitov <ast@kernel.org>,
    Daniel Borkmann <daniel@iogearbox.net>,
    Andrii Nakryiko <andrii@kernel.org>,
    Eduard Zingerman <eddyz87@gmail.com>,
    Kumar Kartikeya Dwivedi <memxor@gmail.com>,
    driver-core@lists.linux.dev,
    cgroups@vger.kernel.org,
    bpf@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

kernfs nodes only point to their parent. To build a path top-down,
kernfs_path_from_node_locked() walks back up from the leaf for each
name, so the work grows with the square of the depth. Reading
/proc/<pid>/cgroup does this with IRQs off and css_set_lock held, so a
read from a deep delegated subtree can hold up fork and exit elsewhere
on the machine, which is certainly suboptimal.

Nobody needs a hierarchy that deep, and it's up to whoever delegates a
subtree to set cgroup.max.depth on it. But cgroup.max.depth defaults to
max, so where that hasn't been done, anyone with a delegated subtree can
make one. As an example, take a 4 CPU VM where one task reads
/proc/self/cgroup in a loop from the bottom of a chain of cgroups. The
median time for a fork() and exit on another CPU is:

    depth of reader    before    after
    (no reader)        51us      52us
    64                 56us      53us
    256                363us     60us
    1024               5.0ms     93us
    2046               21.9ms    117us

The names are a single character, so at 2046 the path is just short of
PATH_MAX.

Let's fill the buffer from the end as we walk up instead, and move the
path to the front once it's complete.

This also changes what happens when the path doesn't fit: we now return
-E2BIG and leave "..." followed by the end of the path in the buffer.
Reads of /proc/<pid>/cgroup then fail with ENAMETOOLONG instead of
getting the first 4095 bytes, and reads of /proc/<pid>/mountinfo fail
with ERANGE once they reach a cgroup mount whose root is such a path.
That's how both behaved until commit ff6d413b0b59 ("kernfs: Convert
kernfs_path_from_node_locked() from strlcpy() to strscpy()"), which
changed these callers to check for -E2BIG but copied the names with
scnprintf(), so it was never returned. Callers which ignore the return
value, like the tracepoints, print the end of the path, which is the
more useful part. pr_cont_kernfs_path() now does the same, rather than
print "(name too long)".

We also now return -E2BIG for a zero length buffer instead of writing to
it, although no caller passes one.

In the same VM, the median time for a read of /proc/self/cgroup from the
bottom of the chain is:

    depth    before    after
    4        304ns     258ns
    16       549ns     396ns
    64       2.8us     1.0us
    256      69us      4.2us
    1024     2.5ms     20us
    2046     12.0ms    43us
    15000    3.3s      643us

At 15000 the path doesn't fit. Before this change it is truncated, and
after it the read fails.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 fs/kernfs/dir.c        | 83 +++++++++++++++++++++++++++---------------
 include/linux/kernfs.h |  7 ++--
 2 files changed, 57 insertions(+), 33 deletions(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 800af10d9511..c305e7b00039 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -94,6 +94,21 @@ static struct kernfs_node *kernfs_common_ancestor(struct kernfs_node *a,
 	return a;
 }
 
+/*
+ * Put @str in front of the path which starts at @buf + *@pos. If it doesn't
+ * all fit, keep the end of it and return false.
+ */
+static bool kernfs_path_prepend(char *buf, size_t *pos, const char *str,
+				size_t len)
+{
+	size_t copy = min(len, *pos);
+
+	*pos -= copy;
+	memcpy(buf + *pos, str + len - copy, copy);
+
+	return copy == len;
+}
+
 /**
  * kernfs_path_from_node_locked - find a pseudo-absolute path to @kn_to,
  * where kn_from is treated as root of the path.
@@ -120,9 +135,10 @@ static struct kernfs_node *kernfs_common_ancestor(struct kernfs_node *a,
  *
  * [3] when @kn_to is %NULL result will be "(null)"
  *
- * Return: the length of the constructed path.  If the path would have been
- * greater than @buflen, @buf contains the truncated path with the trailing
- * '\0'.  On error, -errno is returned.
+ * Return: the length of the constructed path.  If the path doesn't fit in
+ * @buf, -E2BIG is returned and @buf contains "..." followed by as much of
+ * the end of the path as fits, with the trailing '\0'.  On other errors,
+ * -errno is returned.
  */
 static int kernfs_path_from_node_locked(struct kernfs_node *kn_to,
 					struct kernfs_node *kn_from,
@@ -130,9 +146,10 @@ static int kernfs_path_from_node_locked(struct kernfs_node *kn_to,
 {
 	struct kernfs_node *kn, *common;
 	const char parent_str[] = "/..";
-	size_t depth_from, depth_to, len = 0;
-	ssize_t copied;
-	int i, j;
+	size_t depth_from, pos, len, i;
+
+	if (!buflen)
+		return -E2BIG;
 
 	if (!kn_to)
 		return strscpy(buf, "(null)", buflen);
@@ -147,30 +164,38 @@ static int kernfs_path_from_node_locked(struct kernfs_node *kn_to,
 	if (WARN_ON(!common))
 		return -EINVAL;
 
-	depth_to = kernfs_depth(common, kn_to);
 	depth_from = kernfs_depth(common, kn_from);
 
-	buf[0] = '\0';
-
-	for (i = 0; i < depth_from; i++) {
-		copied = strscpy(buf + len, parent_str, buflen - len);
-		if (copied < 0)
-			return copied;
-		len += copied;
-	}
+	/*
+	 * We can only walk towards the root, so fill @buf from the end and
+	 * move the path to the front once it's complete. If the path is too
+	 * long, we stop, keep the end of it and put "..." at the start.
+	 */
+	pos = buflen - 1;
+	buf[pos] = '\0';
 
-	/* Calculate how many bytes we need for the rest */
-	for (i = depth_to - 1; i >= 0; i--) {
-		const char *name;
+	for (kn = kn_to; kn != common; kn = rcu_dereference(kn->__parent)) {
+		const char *name = rcu_dereference(kn->name);
 
-		for (kn = kn_to, j = 0; j < i; j++)
-			kn = rcu_dereference(kn->__parent);
+		if (!kernfs_path_prepend(buf, &pos, name, strlen(name)) ||
+		    !kernfs_path_prepend(buf, &pos, "/", 1))
+			goto too_long;
+	}
 
-		name = rcu_dereference(kn->name);
-		len += scnprintf(buf + len, buflen - len, "/%s", name);
+	for (i = 0; i < depth_from; i++) {
+		if (!kernfs_path_prepend(buf, &pos, parent_str,
+					 sizeof(parent_str) - 1))
+			goto too_long;
 	}
 
+	len = buflen - 1 - pos;
+	memmove(buf, buf + pos, len + 1);
+
 	return len;
+
+too_long:
+	memcpy(buf, "...", min(buflen - 1, 3));
+	return -E2BIG;
 }
 
 /**
@@ -217,9 +242,10 @@ int kernfs_name(struct kernfs_node *kn, char *buf, size_t buflen)
  * path (which includes '..'s) as needed to reach from @from to @to is
  * returned.
  *
- * Return: the length of the constructed path.  If the path would have been
- * greater than @buflen, @buf contains the truncated path with the trailing
- * '\0'.  On error, -errno is returned.
+ * Return: the length of the constructed path.  If the path doesn't fit in
+ * @buf, -E2BIG is returned and @buf contains "..." followed by as much of
+ * the end of the path as fits, with the trailing '\0'.  On other errors,
+ * -errno is returned.
  */
 int kernfs_path_from_node(struct kernfs_node *to, struct kernfs_node *from,
 			  char *buf, size_t buflen)
@@ -271,11 +297,8 @@ void pr_cont_kernfs_path(struct kernfs_node *kn)
 
 	sz = kernfs_path_from_node(kn, NULL, kernfs_pr_cont_buf,
 				   sizeof(kernfs_pr_cont_buf));
-	if (sz < 0) {
-		if (sz == -E2BIG)
-			pr_cont("(name too long)");
-		else
-			pr_cont("(error)");
+	if (sz < 0 && sz != -E2BIG) {
+		pr_cont("(error)");
 		goto out;
 	}
 
diff --git a/include/linux/kernfs.h b/include/linux/kernfs.h
index 73786b567ccd..023474e5247a 100644
--- a/include/linux/kernfs.h
+++ b/include/linux/kernfs.h
@@ -608,9 +608,10 @@ static inline void kernfs_init(void) { }
  *
  * If @kn is NULL result will be "(null)".
  *
- * Returns the length of the full path.  If the full length is equal to or
- * greater than @buflen, @buf contains the truncated path with the trailing
- * '\0'.  On error, -errno is returned.
+ * Return: the length of the constructed path.  If the path doesn't fit in
+ * @buf, -E2BIG is returned and @buf contains "..." followed by as much of
+ * the end of the path as fits, with the trailing '\0'.  On other errors,
+ * -errno is returned.
  */
 static inline int kernfs_path(struct kernfs_node *kn, char *buf, size_t buflen)
 {
-- 
2.56.1

