Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201202;
	b=o1PF56g4kx1ge7H2uHwTTM4A37B5R88sDE4PpWROH9bgD3CQgKRlnSKkNhY3dM0LC/nD
	 7NW8WLNNxovwmHtqjy7eJRYb2E31X9tR3t5uqIiNqW4MVRFOC9cYDMNHHP0MuqaWStp0w
	 +IwGjhKpnADO2k0xYYWt/xUggFISoi3wYDZAL+QZp4Hs74pMlsy+SPCoujxiSN0UbSQCl
	 6/FoSTuMXrfQ2xbY5jO/u2AgQxD6hE+VO1ZPrWkqtcpNPvbRqC18I2e96ZJGGnKEflPRA
	 GwoIyfXbMAjFqUApNnSgzPaxF+NrKlMHMWKvtBTC2LRSHwxwecM2JG7TvPDUo49WdRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tK+ZPqUd5lzNya/e1RarzuBv25f6PUSfhZURTtaHz68=;
	b=IdS6VSgeOTy6ZSSS9LrQxiOyhPznMMfc3VqDolO7dKE4xU8dx3GTjY6s3QUxqdaDYWru
	 +XnO0RjFjs2php1xgTv7s3yDty11npOHdZRgqZY8subG3+F6HJJF4GhfH48ineWHgomrT
	 iTv//BJkNtnJUqDGxR8Q0wM3D5s26rXZLJ9u75Gp+m4xPOnPVahY8bGMHerJP0bRqPSnB
	 T2NO6hseWwR7ApPcXlqLPUvA9X3SrkRKxId8mgpwUJjNJBD7cD37VG3vIPQUv50uYA6Vm
	 mPjOoxiHrhifgNsQGZx1VAis9IURZnMihsahJrhwS22vdvrKzqpCXrb9cK4mi4g4CjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lnIDecvj;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3C1606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF3C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lnIDecvj
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso217096a12.2
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201201; x=1797806001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tK+ZPqUd5lzNya/e1RarzuBv25f6PUSfhZURTtaHz68=;
        b=lnIDecvjYWN6yq+n6Kn+652cgCmZFwMnWcw5Wf89GEYZ/Uxl1iwKN5hNWb2DVfrpw+
         27Lb0gt3IQrtSiu4zKygjtbO9kUw1uUDmWW/F0zBEVRuS2x8qR+4FWMwujEQOZWdjy4h
         zjMGy9KzWJD3fNHiTJwqXbkCgmXh5dJ0i6NboAllTRl8IDuxuKPr92uZrIgOzjNHm296
         AqTa3Nd/k3SAK0nPVy253zypHamEvbG6VDktAWQAIiOXyPAnZcgm5AI5nZpXdad2gx8j
         MdVBIcVaihkstzq3++yX0pfOSWo7YZtK/ct7b1PsKLUW1s5UzsQiJovOavjJLPAau71p
         C6Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201201; x=1797806001;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tK+ZPqUd5lzNya/e1RarzuBv25f6PUSfhZURTtaHz68=;
        b=fWWS2llv7rmEuAbeznp+nz9p7eDSX+ebxrNCNszrQXun5KEJT+XC+L9PQ1NCCIP6Zf
         GpxBlSl7ambDJc9aYHXF2Df0cVw6NzdLaJZMS4JQmPpQFatl31qQudCsOYxELC+2DjYG
         XIsNr52yWkMLGpdczZZKFC4UwM/BllOT71BPjcKzE3LB25vEQsTtMZrnu6LlOrvdPV1M
         I/0mF1abAbNyTdjwoodvMRG9M+DiZwLavLdbj++U9A7/K5o4NSEx8TnA2ZGnNmX989Kh
         l9D/rLBllyLHEopxLyXH2095G4LxDN67QOaTD/o/11i54sSCJfYW4WAUPvtzhHoS8v6v
         JloA==
X-Gm-Message-State: APuU4Z+Tue6TvxfIc1S1K3qedOhHS7/k1X+G3CKvrQlPxAOJK+n17rVa
	tTx/5+Jx7iwCyneHb6CsESj7e0vQRa4YNNYf8llmLX6Mw/cLziVjjmDqDG73QQ==
X-Gm-Gg: AZFdTZc2Dm/it3iBYBXlHjmXB1TNG39KOTADn8MEtqQToH4ut8NZbNDpIxUwq3I6ux3
	FML3KnoHZ3hBOQLsWgdLznmmDHW9K2uHx/Al/2JEIFiraw5wJrjmzGnvvcxgJmkfWEgcDtfTa4n
	2/bGSPlnY0JenqAXeqCneqHmdUv6a/3YL3eLgQWX7iA5KpvQDhkIa2CSgcnH4hqaM0S0xh9RXfw
	DshKxSr+DuBCUMqRy0UKtxw93prRBQbgyMmXWnxWWsMv7RO5cf65nRFvjxaTz1EjU982HRcgsfE
	KgWfZ7bjYfdleO5N9bFneEEBq9I6PxG8qlsWXMsy9Mgpvvc38bo+zf+HUM0CMiIwQ1eRIgYtRqw
	+m3+pkiGf9lZUO/o25kzKrCpdOQYkGoWKHwfqNYXlN8YXHvlsAnQTK/OvgIXZq91+RPLTiw626w
	uGhnczpABAgBh+PkbsjJC//x0TOkvmE8QLMLg0VCVhKG53wANsG4K7gVJLQdalL3rN6j5B491y+
	K8dtR9DMNPu16rY0zfRwanhgZI4q+EV1ojAGVshqd/eQtd6I9JHJHH3ZjLfb2jTWJAKKj41XO3o
	o/n0Tkf4PcjgYOcA+LN3hPhn7G7N6uP3rweE7xVHcHTqSeM2xHs5Su9Z4vOLXqv8RdarknIucZE
	lWExjd3dmO/ZvwG9REkbhntz+wHFMumPC2/VUbv8oyIJXTAC+ok4wf1oh9u7v9roHgjLLQvEHnx
	ZvnTwOnmFkkBpdw3Ze3Uc=
X-Received: by 2002:a05:6a20:c898:b0:423:8c6f:1dee with SMTP id adf61e73a8af0-4238c6f22f7mr2880487637.37.1797201201046;
        Sun, 13 Dec 2026 14:33:21 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448ad753sm1815702b3a.9.2026.12.13.14.33.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:33:20 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 18/22] resolve_btfids: Prefer generic errnos
Date: Sun, 13 Dec 2026 22:31:22 +0000
Message-ID: <20261213223126.3689016-19-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

Some errnos have a special meaning for a caller. A generic errno usually
means only "the call failed":

  viommu_probe_device()
    -ENODEV  ->  "the device has no IOMMU", the caller continues
    -ENOMEM  ->  the probe fails

A program needs only one errno to fail a call. So prefer the generic
errnos, which are -ENOMEM, -EACCES, -EFAULT and -EINVAL:

  the tag has a generic errno   ->  keep only generic errnos and -EPERM
  the tag has no generic errno  ->  keep all errnos

This removes no tag. On x86-64 with clang, 4262 of 16567 tags lose some
errnos. A program that returns a removed errno no longer loads.

The scan can find different errnos with each compiler. For example, in
__sys_connect():

          tag before                            tag after
  GCC     -EBADF                                -EBADF
  clang   -EBADF, -ENOTSOCK, -EFAULT, -EINVAL   -EFAULT, -EINVAL

Then a program cannot use the same errno on both kernels. The number of
functions with this problem goes from 8 to 164.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/resolve_btfids/fmodret.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/tools/bpf/resolve_btfids/fmodret.c b/tools/bpf/resolve_btfids/fmodret.c
index 17c74a65e12c..a6794394f3b5 100644
--- a/tools/bpf/resolve_btfids/fmodret.c
+++ b/tools/bpf/resolve_btfids/fmodret.c
@@ -171,6 +171,29 @@ static bool means_failure(int error, bool async)
 	       error != -4 && error != -17;
 }
 
+/*
+ * -ENOMEM, -EACCES, -EFAULT and -EINVAL are generic failures. A caller may treat another
+ * errno, such as -ENOENT, -EBUSY or -EOPNOTSUPP, as a status code.
+ */
+static bool is_generic_errno(int error)
+{
+	return error == -12 || error == -13 || error == -14 || error == -22;
+}
+
+/* If one of the NR ERRORS is generic, keep only those and -EPERM. Return how many are left */
+static size_t prefer_generic_errnos(int *errors, size_t nr)
+{
+	bool has_generic = false;
+	size_t i, n = 0;
+
+	for (i = 0; i < nr; i++)
+		has_generic |= is_generic_errno(errors[i]);
+	for (i = 0; i < nr; i++)
+		if (!has_generic || is_generic_errno(errors[i]) || errors[i] == -1)
+			errors[n++] = errors[i];
+	return n;
+}
+
 static int cmp_error(const void *va, const void *vb)
 {
 	return *(const int *)va - *(const int *)vb;
@@ -197,6 +220,7 @@ static bool format_tag(char *tag, const int64_t *values, size_t nr, __u32 size,
 		if ((size == 4 || values[i] == error) && means_failure(error, async))
 			errors[n++] = error;
 	}
+	n = prefer_generic_errnos(errors, n);
 	qsort(errors, n, sizeof(*errors), cmp_error);
 	tag += sprintf(tag, TAG);
 	for (i = 0; i < n; i++)
-- 
2.55.0

