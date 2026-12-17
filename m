Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521032;
	b=IRsUUw0cgLxn8c3NiB3NZdpQs7yZlB0V/xfrw8xHeXP/sYj7p8CXDY70NXAOMCT0ETFU
	 8SE3NpvYXehM18N3IWHwFz9KBXpE9RhMx0cbeLHkuv7vZljilSKW/eBOTfBE9wXDYHfGS
	 svYDVR1NSHwfJ60yYkjy+oScmkUXibfizQP2e/ewmOAEAiaGNnl9c0z8b55+FadqDZIfT
	 x+YUE9uZKR1kj0FjFzWxcRpRoDm8oB79W0RL6HAUwqZCMAmWLgvv7nLDKiBL1bABCBXAr
	 TRRcGJfCUIL7jKcM+Oh4Kz4chW8hszDCbxmlXOstCVrdcAdW+2i3e4hjBQFgfZOmkyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521032;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eazMuhiM2vpS4olnZ5OlAfWlIPb3M0Ehf8RZwjLkV/0=;
	b=NGWHEK5xcB+N7BArppLT9OCnmwy8mSUhPND8CAlsST9I4V4yNWE9a0VQst5ID4/4cjA1
	 vJZRIfbeZAYIdr6XaKCW54eAaziK+U1oOvIg67nPoFFUghMoWIXVZe6+9b8cNesVqGJQv
	 O1FXSDzNjZBNO6/ZtJCTst7hZm98exz11IsjVKbYmbWJYOo3ZMBEmPsd8C3piyn5uD0HM
	 quzl7uMxWqRlQRIFjCvoWnetbXvFWrseGG5s2kMAAEznt9HmZ6NYsIWuhxhbcSAdDqRHH
	 k279+YSAT0Fa1KT5Fd0T5jbh+zPtdq2kVrMRkjzP9gaBw4nGcXeowEYD4fbPB3+oMcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0VG3uLc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD52606A337
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0VG3uLc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838331F008B5;
	Thu, 17 Dec 2026 15:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521032;
	bh=eazMuhiM2vpS4olnZ5OlAfWlIPb3M0Ehf8RZwjLkV/0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D0VG3uLc62n1LI4UcRU2Tu8LsHxku1NRSoWEykuucA1EGB+87EWD1IDDTcR4JALEH
	 iCg3NW15vS+E2ZQEh2RPXwHQY6QUvGjR07ViMorfcoZRYxUIRjPE7OhR8X/NHOsB4Z
	 5A1E2nFmfrX059auFs4fUOEN9YkZX7KnBiJhir8fKV8Fd/tXD48vYBWzRq7XTNt+MG
	 9WQswLXYauw5ighS++4blHRmIPkSYOCGNi+sXmrSZFYY4aLo/bv1+IMdv1MY9gIS/b
	 uyBCCS/FC7XapzfViwpYHQ2Jt3A7RlUmq+CHlqGyum9righiH1yQA1JV5Tx9cnujO4
	 fz8/UiBjKv7kQ==
Message-ID: <sashiko-outbox-275562@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 1/8] samples/bpf: remove already dropped tests
 from gitignore
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWxleGlzIExvdGhvcsOpIChlQlBGIEZvdW5kYXRpb24p?= <alexis.lothore@bootlin.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261217-drop_kprobe_samples-v1-1-561ac9b1a3b9@bootlin.com>
References: <20261217-drop_kprobe_samples-v1-0-561ac9b1a3b9@bootlin.com>
 <20261217-drop_kprobe_samples-v1-1-561ac9b1a3b9@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 15:23:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] samples/bpf: incomplete cleanup of stale entries in .gitignore
- [Low] samples/bpf: commit message omits tracex7 removal from
  .gitignore
--

commit fd319b4f1563a068d1a8b8067fd5ce1ea52d7232
Author: Alexis Lothor=C3=A9 (eBPF Foundation) <alexis.lothore@bootlin.com>

samples/bpf: remove already dropped tests from gitignore

This commit removes the tracex2 and tracex7 entries from
samples/bpf/.gitignore after those samples were previously deleted.

> Remove tracex2 from the .gitignore file as it is not part of the samples
> anymore.

[Severity: Low]
This paragraph mentions removing only tracex2, whereas the diff removes both
tracex2 and tracex7.

> diff --git a/samples/bpf/.gitignore b/samples/bpf/.gitignore
> index 298124e90c041..b5b2ba63bea65 100644
> --- a/samples/bpf/.gitignore
> +++ b/samples/bpf/.gitignore
> @@ -28,11 +28,9 @@ test_map_in_map
>  test_probe_write_user
>  trace_output
>  tracex1
> -tracex2
>  tracex3
>  tracex4
>  tracex5
> -tracex7

[Severity: Low]
Should test_probe_write_user and testfile.img also be removed here?

Commit 118740b87015 ("samples/bpf: remove obsolete tracing related tests")
removed test_probe_write_user and test_override_return.sh alongside tracex7,
and testfile.img was added by commit 14846dda634e ("samples, bpf: Add trace=
x7
test file to .gitignore") specifically for those tests.

Six other stale cgroup sample entries also remain in samples/bpf/.gitignore
after their sources were removed: test_cgrp2_array_pin, test_cgrp2_attach,
test_cgrp2_attach2, test_cgrp2_sock, test_cgrp2_sock2, and
test_current_task_under_cgroup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-drop_kprob=
e_samples-v1-0-561ac9b1a3b9@bootlin.com?part=3D1
