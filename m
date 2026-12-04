Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423336;
	b=1WwI4nrPODkodDtcjJ9xMH/RHPJ6bouXrGYLn5adzg9U72FvFadSO5JcNftrezMDHgpY
	 jW3QCHTElRqWpfJO1KzExPd0Ozfqoiuj2XecxgXAEl7O2TI9anKGFvdn1aVK7tWcWYmye
	 M2TkqiIMoFa3bHyCV8tYtLolHdys1EozpQrdtdBiRlZCzjzUCF1G0kllbgGOQ4zTxfpgl
	 U2/KrcN4ipispeQOCVWMbuxiuK4iiMEOuyXhHN3toZxNPsukDmVqfLLyXgEviPZF114Eu
	 JytTlFxgjTNu4+b9KqNkmDKCQBArPIzS3xHeYBHCIqpCX84TU29R9G4YpL0MEdqwnKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=G0G6e624kT0Mh8QTqP7RbzYyDrWt4qRG2eMA144E5Lg=;
	b=Eun4F9PuSRvuLTWA4Nz8km2/e9Htfe4jJ7qTZhJcPrTKDYs0OOzb4hCpt21DC44HCSpq
	 4jgY8yvJZnUMQE0WG43+dwMUz7e2iuKquVXBgY4UAWqnmNl6S1LBCzlGFZUQDU7uf8aPA
	 LfAnhblZ2QWJj2xc9+V3EmUmw7hUtSMmP7pXmSd5U9m+1U5UGSiih43acaNvTztHobndP
	 exbvp5PCoZcvdfHF+hvfBf6409e4maB9usXd7PpRJuDpbqbLivrqgLxxBAmoPeTZjGPAU
	 YUVEPQET1uvXOJ2kBdoalc7Oj4g2vaYloIP59B+IvYeDzmKJ9Sed2+SVIJubrvL1Jqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GfcYwwO7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F02B606A337
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 22:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F02B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GfcYwwO7
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so1299a12.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 14:28:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423335; cv=none;
        d=google.com; s=arc-20260327;
        b=Gu4BKq0WMfZW6jXcqvY5sQQCj3JZ+NVq2nDZQq161Ib0kdyjAoiLp13mFd4hs8Un8K
         TsW+Movp2twNZfP2VGqn1j5hFw7opShU7x9nRUSA21QojB7NqsEjucVy1JPfxvL7BLoI
         cRj07SoHzxARxjsL18KVSv37r4XwqGKcIMwU1IqSLIBg6X31PF+Y8fqHoVPkSYugHCSL
         3cO6S39sHRwkhjtOdk/QVJUapCCiOE6uczIqWaQ40evz/nIWVzqN7BzSnlN9rj9R8gr8
         cNAEuUbPkrX99jtbFjojy90SdRCXKMZcTb19x4Y1aO3yXBgDdRa3byhFXfpxXEyTUM0I
         rZlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=G0G6e624kT0Mh8QTqP7RbzYyDrWt4qRG2eMA144E5Lg=;
        fh=9edQvUC1T/DSqRf6oGU8s0Sox+mip6v/TyhNeCAw5Ho=;
        b=BqUxTPWJoLupP2kGH7IpImgEcopMLamU3giEp7LtfUMVdkUugLGzMMCcWTmW57vpzG
         4Ppb+PJsVTDxc0ClOqqJaTSdOkhNgXDlSHl3A93AHyZ3lIgC9S6HgCNqor7hzFRhb3cz
         pmGZpt1xWG4v18g+pwYRhId3Vc83z7OxWzm+NE1tnTa/x2s4/8KE2stzML3tzJHyFYam
         DHvtaXO+lr3H3Y2p8bFHPGmiftGcP79PAOShc0oJfev2USkVvO0M5MF85CjzR+8O1Lai
         XZn7raUgkjo0tme5BmlyjeTYMKie3H4+pLuEIUedHeSOqQTi0swFKJjzs9BKI5CfF4/M
         ozhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796423335; x=1797028135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G0G6e624kT0Mh8QTqP7RbzYyDrWt4qRG2eMA144E5Lg=;
        b=GfcYwwO76dsehdjQMaKgiKVEivZlVKDCsvmG7+uH0TeGOK1p/+6pI2/PIKpUQMU48A
         96JB8q95esl13BYy3Z0VbDK19ZG3DcnUQFtcCdBuOKm0VRSPUaXhPKdLkZIpxxmaj0Oa
         8Z2VEvJ2eLS+c9qwKEKzoH2xwVWvc1WxtGTkuG9K2balb6zN3UcDlbo6vXxYT/i8V7U5
         FUITmUX7admTnMJPGRHJSi6hyDQVkiM2XjVUbdewV8SvFBIFhdkbtyGf+aAdLOU5AtIg
         qk1USKzCB2rj90Oua4k2g746LEnv28o/pXPuK7/iPDaDADsiElKp5tBGuTqtblqfoSLH
         EOLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423335; x=1797028135;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G0G6e624kT0Mh8QTqP7RbzYyDrWt4qRG2eMA144E5Lg=;
        b=CQxsqXA4wOqm/CvNTuR1U5hfrYWuAuFKwDJmK4t/ZcMVKKq3CG2+LdMFJz4LYGfr0B
         uFAp83DYhBVX2t9XL4RSESepReJl31wQA+bX/0CkHBsc0Mzg/0qmvaNKCzwMO3YGFKAH
         kDrVYAhIgBOD7mioiONJ4ixygYPtHsTyd+ZWYsgcOxgPGJRCTsYKHvQOqF/mAcbSlQTf
         fRSM3g6ZjXqxTfX+33S4drDdLojJwfELXBf/zEvW+ke4rzbpmDtfBr1KuiYuB46f9NYj
         xgnJIbD2MPaC+Wxi4O1LLfGPq6BGQ+ZUoEvUh4ucSFNkezBMGnieZfx4YnaScJjVDY0v
         CzEw==
X-Forwarded-Encrypted: i=1; AL+hErG82ZdVeW6jZyhv0ttClscGzIrDAibFIw+hF/Wz0CVfaZ+2YD+3NylNbSM2OkYtxyfkhYg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMAbTRWbgESROSms0kkVglj6ZJOqyWKC8zzO7wIOvtyFg972Ha
	3QeFpNv4zuiRLkfh6sS7iHgasL00cBDaEyGZ/9+nSZYTVdYEU3ibKuo0EM6c0C8bA+CK8SzxEKH
	dDTfRt0FmvfINGknsEq+HYndYPnmXPXo56wtp76VK
X-Gm-Gg: AZFdTZcHIJZ+BxA7NQ9zvFyKKJNJo5dKGoxqhh9YSMhJ9wJ7c0xtWz3HOgMjr4Qo1O5
	S5kmqIb7QMow0+F1KnpsL+BHKFiPdsBmHRfHDNbkgn5fCW8mcIISIuQm786A4Tr1ucDPMu3aHrA
	5z3RXPvWa1slz3EFb9GjvOh6AJtell++cbZR86YIj/u2ErZGmXoYybPNGS/XytELTdCaS56A95t
	qp7DS/m1c/plpa7skYpZ7I6MbUqZbketScqa/vMgsynlckaK0zJBjZYdlxakX2be9AvdemF9iJz
	fSPQcaxEsuIoToBMja9GTd/yJmidLmzXTZf4+dBzHp0cPG8Al11R5gD3PJxO+nxPB6eQF9P8qRA
	aST/O6sKxeWL+P23DpAUdxitc3rVzXKCxJsvjSw==
X-Received: by 2002:a05:6402:11cd:b0:6bc:ab23:6ff1 with SMTP id
 4fb4d7f45d1cf-6bce062ce15mr2590a12.9.1796423334473; Fri, 04 Dec 2026 14:28:54
 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <62d1a0251d6eef295df7215f274cce53dec2d6e9.1796329894.git.tavip@google.com>
 <CAHS8izMK78wmAiYvsLL4XAamu_UwnyCE=y5+YYDBgHEKSzS6dg@mail.gmail.com>
In-Reply-To: <CAHS8izMK78wmAiYvsLL4XAamu_UwnyCE=y5+YYDBgHEKSzS6dg@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Fri, 4 Dec 2026 14:28:42 -0800
X-Gm-Features: Aa3M54pEiemXI_ZobElxMwQqyjnD9i9qtsfELI6fS0HX9w_Bfr5YCY9RKkAYKtQ
Message-ID: <CAGWr4cSNQp0HHWSviVJXgpFjOAu0J-UPSLBpUB=CQkHhN8j7KA@mail.gmail.com>
Subject: Re: [PATCH net 09/10] selftests: drv-net: devmem: test unreadable
 kTLS RX
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 10:49=E2=80=AFAM Mina Almasry <almasrymina@google.co=
m> wrote:
>
> On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com=
> wrote:
> >
> > Add an end-to-end devmem.py protocol regression test covering unreadabl=
e
> > net_iov skbs on kTLS TLS_RX decryption, verifying that configuring
> > TLS_RX on a socket with queued unreadable devmem fragments rejects the
> > record cleanly with EFAULT.
> >
> > Bind the devmem RX queue directly from Python rather than via ncdevmem
> > so the test owns the TCP socket and can install TLS_RX while unreadable
> > devmem fragments are already queued.
> >
> > Assisted-by: LLM
> > Signed-off-by: Octavian Purdila <tavip@google.com>
>
> I would drop this. ktLS + unreadable is not an interesting use case
> worthy of a test case in the tree. It's just an LLM-ism to add a test
> for everything it does I think.
>

Fine with me, I'll drop it.

> --
> Thanks,
> Mina
