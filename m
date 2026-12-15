Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350984;
	b=SqiAclUOkGvEjHqRfPgpgVoUf2Idl2eiT47AbjzHzWSP+yXvihvRdGlUZcAYtE1aaFF1
	 G3GCJ62iUG5RQoHYajbY2Tn0Z3Y0yLP63GpWv83c2gVcU5X4CdJCDbUbE2ffauHIKyqLK
	 6zioYz0kb/LNIoa74aCuo/XfanWPf5btEEJrMdaKIEdaY7AEnQ+2e8eoC7VUOLRMunFHd
	 gZLvqBrJQrB40uC6sgH32oLRQuHeBC6moEl8/0e01L6Jw8H37vF/BQy/T3l4ZmmwtUOlp
	 m6uNaBk6sBp4P9lt5ASiGMVw7oQ7W3z4RMffSDPAL6B9xu5gZU1+TWt1NKowopQdNxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350984;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XzVi240LWl/UWYjpqv0DiW6aBjOWXhrD4igD3TGX5kk=;
	b=WDk1/o9IzjyjI4xZ08L913TqgND4q37EHmyUSKTPh+nyCWMnG71Qfo36MhzyMhDFdpYP
	 GUyFUa1hwdWlWgR1msRAVVe5ivu8DO6T7+DuNwCCJ3ouc4U5ToQIYF5XFWrlBguvDdu+D
	 yu2MBrvKlCOi8XLMBrxlood5gwcoIqxeVhyvRVk7gGOLHfD0HlKgQN3oLm2fQwl+eDC+e
	 ueP9Kxz3L1ZDbaacPuS5p94yrD8mtZvU0cQGYMzgQJl5O8OE1/kFGigUi1SIKvhMU81WS
	 evsVpHmZajuALv2Qt8/ZKjO3bz4zZY8r5efuxXhTN7Kh2CClE9YAh5KlJKgizkJCTvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bt3M7zTq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D9CD606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bt3M7zTq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B74DB1F00936;
	Tue, 15 Dec 2026 16:09:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350983;
	bh=XzVi240LWl/UWYjpqv0DiW6aBjOWXhrD4igD3TGX5kk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Bt3M7zTq0Id0Jz8gnmihwOteK6tK9lQacc/PIttpZj/N8Dm5n1aeoLiz9mARzy9wx
	 OQ4n/t9p8BythPFr0lBmDdmq6ERsRpYBoi9lqxu1vNB4gk2Q9vPTqtiaTWjppfT/+0
	 mstuWYS3+9qo2M3ezQXsjq5R9wPy3b2N5Le6m++jEC3obMOOmbJa2TN6UZ3ZyuZpp/
	 wdKXAIRzuIun8n1STxCmIwX9k38qofQiU36qkaNtwBJnO9x8HJFHNW119cYBzcv91q
	 xlz8t9qEpLbVPodm1gEn4R+8e7O7nWaxYlmyQiWaInCCa1rr5vkANgfpOIj1z9pOeg
	 KtjfT0SZUuu8A==
Message-ID: <sashiko-outbox-271049@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 10/10] selftests/bpf: Add tests for the ring
 buffer record API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <517d56c28eba37916fea1b80c01e5eeae4318d31.1797349889.git.memxor@gmail.com>
References: <cover.1797349889.git.memxor@gmail.com>
 <517d56c28eba37916fea1b80c01e5eeae4318d31.1797349889.git.memxor@gmail.com>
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
Date: Tue, 15 Dec 2026 16:09:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: race with irq_work wakeup in subtest_manager()
  wait_both
--

commit 9b0287864c2c1a11c14aa23f8d57e65eb7c70230
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

selftests/bpf: Add tests for the ring buffer record API

This commit adds BPF selftests covering the ring buffer record API
(ring__next(), ring__release(), ring__rewind(), ring__invalidated(),
ring__new(), ring__free(), and ring_buffer__wait()) for regular and
overwritable ring buffers.

> diff --git a/tools/testing/selftests/bpf/prog_tests/ringbuf_rec.c b/tools=
/testing/selftests/bpf/prog_tests/ringbuf_rec.c
> new file mode 100644
> index 0000000000000..b32fa2a9abb10
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/ringbuf_rec.c

[ ... ]

> +static void subtest_manager(void)
> +{

[ ... ]

> +	/* ring_buffer__wait() returns the number of rings with data and consum=
es nothing. */
> +	ASSERT_EQ(ring_buffer__wait(rb, 0), 0, "wait_empty");
> +	if (produce_n(ow_fd, 0, 2, 16))
> +		goto out_rb;
> +	ASSERT_EQ(ring_buffer__wait(rb, 1000), 1, "wait_one");
> +	if (produce_n(normal_fd, 0, 3, 16))
> +		goto out_rb;
> +	ASSERT_EQ(ring_buffer__wait(rb, 1000), 2, "wait_both");

[Severity: Medium]
Can the wait_both check race with r_cb's asynchronous irq_work wakeup and
fail spuriously?

Both rings are registered on the epoll fd with level-triggered EPOLLIN.
After wait_one returns 1, r_ow still has unconsumed records, so
ep_deliver_event() re-queues r_ow onto ep->rdllist.

produce_n(normal_fd, ...) then commits records to r_cb and queues rb->work
via irq_work_queue().  Because bpf_ringbuf_alloc() initializes rb->work
without IRQ_WORK_HARD_IRQ, bpf_ringbuf_notify() runs asynchronously (for
example via irq_workd under CONFIG_PREEMPT_RT).

test task                         irq_workd
produce_n(ow_fd, ...)
ring_buffer__wait(rb, 1000) -> 1
  re-queues r_ow on ep->rdllist
produce_n(normal_fd, ...)
  irq_work_queue(&rb_cb->work)
ring_buffer__wait(rb, 1000)
  ep_poll() sees r_ow ready
  returns 1 immediately           <-- wait_both expects 2
                                  bpf_ringbuf_notify()
                                    wake_up_all(&rb_cb->waitq)

Because r_ow is already on ep->rdllist, ep_poll() returns 1 immediately
without waiting for the 1000 ms timeout or for bpf_ringbuf_notify() to add
r_cb, failing the wait_both assertion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797349889.gi=
t.memxor@gmail.com?part=3D10
