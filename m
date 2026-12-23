Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798048601;
	b=f8be6cCBH71WSpGidUmLdYPv03lAX6Mp5WMtsxi7grWTafwTIMmrU0uKnohtV3qn7wHQ
	 7w34cx5Z0LTduptzfIwtW5KhLXVis1hWV1/BuEwySoP0QtomcM+Sah58lEa0rvFWF5SBb
	 6pfb6V0Qq7y5RBK+FX/QiqMXJbxw5czQcKwhnj8rlQWjKb4HtJ2NvPo0I4tzJXyQUTIJG
	 d46AeAvQVL6FenpxI5RnESFCFWNo4sLv8RM2Rykx71Y0XKI43xyqeYs8FB3tHu8EHOqIh
	 hBwkJvMCQ+TFjazSsuZ6U7dgzX1fJ0IARG3rhLFhnQmIkQ8KQqidzBM+XKjZGOyXcvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kmxYsqrAFr0Ceys9eyHT9uEWVXibMGff7kWkcbdbOA0=;
	b=pBNjEnl6uPO5oBcxf6mHtpUXMVQFBsdfP5i6lSGLXPsjAa8fnkupMOvkwEcNDQzFq0KD
	 Z2hrCdt8lljP/t/B+GZXoYF7fDuG6FSomODIkAqGOP/kown3IsP+ADnsYs3R0+Gx+S9pi
	 5ciJ8Gidvh/+TswkZlG0exIcK+NekucQpmn227O0BipkE094EPTiIixDceSoej6HjSyRE
	 d7ZI437S23jym82VqTTmwnQ2panRoTfeJor9jgRxokHnCAQHsz65aF6Za/5CDeOv4LO/w
	 XNjRkycQhsmnc2Avm4BFkQ39rmpYNVHemyHtKUS4MlfVHx+bkqGef5izcYw0+Rqij5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tKmNsQR5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4866F606A31F
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 17:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4866F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tKmNsQR5
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2617467a12.2
        for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 09:56:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798048600; cv=none;
        d=google.com; s=arc-20260327;
        b=Y4gz6fakcTZ6Ehm1NW3SDOQzhEp4fBt4WSK2M+bAbANyC6h5w4OsRvY56j7F8nYYA0
         Nj+79US9NRrut/4QSSVlDPRkF+/JRHrnpZigVLJWhonpwEcVPJxIrP8NKrJmrJ/hF0HP
         ABru18/rXWUbFLMy/AYhhUD9eJOBQFuKje2fxcD9HTCAvMA5iTLJxfR1Ra1UELqt7C8h
         wLb3UcD3fW1GHXzWHJaKbkekE/2OHudvqc7QcxUNDfi+pMgjkdBxput3DUWMGmmpMfkv
         2ayuoMiLLMbQCZw1r0HhEP7NGI3ybX7wrXsadu3BJQtieInButaU+hJsLS2WSbvCdNzL
         mHGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kmxYsqrAFr0Ceys9eyHT9uEWVXibMGff7kWkcbdbOA0=;
        fh=EGLKPWU2keCCG8teVH2fUO7YXGUuq5S/LkQN8G2Y560=;
        b=lkHV4Y2zB4tVZ4fc5xcaycyhXf7araCgAWok4uEdiaGHgdGHh3P+afJBpmOcbCTa6a
         OPtQ1dB/yE2DMw2IywRto0CRf9EJBTgJRPmXNu5OVdLzJuZcAJC3nMbffa1XPqDPxEIQ
         JqdR0rX9Z+cL+R8C9UeQQdDi/oQf+JEHrS5YyjTbFnzZBDWKACqeVQ9Jy4jIOL0W1LAY
         iSFpHA61wabGq+nnRvH8qAxQSE6cfZlh9fqrt4M5BG1fJjPXBbi2ihcOJev8YIPoLWF5
         7GcCX7kQvzWgMG2XQkLHIPRGenc1h/rfn/N6VXvqOAQVB4jnXZeZhlxSuA5pWtFYaKaB
         D2eQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048600; x=1798653400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kmxYsqrAFr0Ceys9eyHT9uEWVXibMGff7kWkcbdbOA0=;
        b=tKmNsQR5ZZO5aE+Otwu8d8PunnzEPqI78Ufod1MFzcvleJnA/y2xMu9Shw9Jh/QOoT
         a9JEXwbzhwNcF03T1TocfzTsGReqKkv1gxP+4wjKlO4gpqxDV98x/eJrdQjII2wTNKVH
         /+t0w1HSuPCSKVjR/kEWKnQlfi7xrpHpUOkqDhpVPmGUtocAtR3js/gqubyNQummppiD
         NNJCkJwqp7FPVcuJ0c56MoXw8hzaafJyX0hmhM+4XV1eqbwVCVxGfDMXESQM6ZK4FYNB
         mdoEO0HU5+gT/wt83NqRAZOAM5U+WPmuZciwrB5JOHqEYlH0VRTdBUywcMOnxGf9R+ET
         q9Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048600; x=1798653400;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kmxYsqrAFr0Ceys9eyHT9uEWVXibMGff7kWkcbdbOA0=;
        b=VmM7y/mY7kFUvVGm8r38NdwdYurzJaHei9grD4ZGDdzGoDPmf7IVcbZHB1ZTj71PeA
         8rCJR4RqNKXk7oTKQXP/aZvbhPPHmJ+DJxic7SOypLJB4dvrTZqBrBUexXyevSUAFnaf
         LtXLiUt5GgP4FdbUI9/oA5F0vHod5JmtF2Ih5awq0/EWiT4tHJyjudD6G+UQUCKZnmv+
         fB0s9oJOClyOWSjAj6czy4gj+9LDFkoSVk7QrjrQKqVFXmwTs7/AEsMGB5IOsoyII7YE
         ZfAPEleAU77wxkFv3AWYWhy/uycvov70oBUBsWoB+3haMgfZh75gZ21sT7IbkIazzAHs
         q1uw==
X-Forwarded-Encrypted: i=1; AL+hErHIJgojzO6fQZP24FW0mPFBlUv8VA6gqrlzJYO3LosENpFe4fS8W0ibcc6I0ntgBdteYek=@vger.kernel.org
X-Gm-Message-State: AB4q+uHttnlU1K/FnF/9VdB54XxboBlfhercCaJbncjd9ztoid33M4ez
	l4lC8Wf/4eog5st2idR0s7bCbGpOGkiNZgj56IwARIBMOUe004xvUIOyj5ZSPgqGcDPK27USGAO
	n4+A0I3Gm82QMGXqmnr7FYfGWnlCwe3U=
X-Gm-Gg: AZFdTZdDJ8VMVDJmY4Yw4auj0DTR458yr/+uw3Vsx5HmeV6qhhCUXnrFfuhXEcvXPzB
	VxsPix8AATrDnbnssAA1NHksxAAqq7xtCcCWo2fiqvwOmG6hphujucHuO2FaFF5p/gUYgQttIGo
	c0UV9ikkWE32hWjC0iS9Fwh4M/Pj9Hh96ndlaJC7HUur8Y7xhlwhQqHO3RoKtwTf+X+ioZVhDU9
	2aWu4g9pFK1p+mJqBh0vg6mhM/3QdU/jyDlPaBge49gD9VoRXCKvUrg8KHyZuJFsbhBdMto1An8
	f30KkrasgXbBzpbSw7fe+mawJ6Hdd64KrlG17RwrFHNpu9v404XTZoW4r8R7CxDNPFyMGcECbLe
	qCSI02qBTrGiPm4t4VOnweMI6o8OVhFKw037ANXMRfv7l4PC6VUCofmYA4MgDWKZNPb6UzFb1xt
	c=
X-Received: by 2002:a05:6402:3643:b0:6ba:a79a:348 with SMTP id
 4fb4d7f45d1cf-6d2ff9c77b4mr3964903a12.28.1798048599453; Wed, 23 Dec 2026
 09:56:39 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223030007.4162006-1-alexei.starovoitov@gmail.com>
In-Reply-To: <20261223030007.4162006-1-alexei.starovoitov@gmail.com>
From: Puranjay Mohan <puranjay12@gmail.com>
Date: Wed, 23 Dec 2026 17:56:27 +0000
X-Gm-Features: Aa3M54pUxa9FnlRrAJn7otDUM0QF6rJWNDDUlg1gEDeqhntKwJkSM_liX_NBfP0
Message-ID: <CANk7y0iqTBgp5TL-d1GLutWXPpbUqjMzpMkdf=nXqNQDVwtSLQ@mail.gmail.com>
Subject: Re: [PATCH rcu] srcu: Don't take debugobjects locks before
 call_srcu() defers
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: rcu@vger.kernel.org, paulmck@kernel.org, jfern@kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 3:00=E2=80=AFAM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> From: Alexei Starovoitov <ast@kernel.org>
>
> call_srcu() can be called from any context. BPF relies on that when it
> calls call_rcu_tasks_trace() from NMI and from tracing progs. When irqs
> are disabled call_srcu() adds the callback to an llist and leaves all
> locking to irq_work.
[...]

rcutorture's nmi_calls hits the same lockdep report for srcu, srcud
and tasks-tracing, and it's gone with this patch. A deferred duplicate
can corrupt the callback list again, as in v7.4, so I'll follow up
with staging entries for SRCU like my call_rcu() series [1] does.

Reviewed-by: Puranjay Mohan <puranjay@kernel.org>
Tested-by: Puranjay Mohan <puranjay@kernel.org>

[1] https://lore.kernel.org/all/20261221145459.1796926-1-puranjay@kernel.or=
g/
