Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089921;
	b=mU4GKJ5zSgH1mwB77a9avhcQRBmqDIVTedrrJQjKumffthkyeLFivNsA/weNzM+d4tMH
	 imyqPXQNhEKb95Uk73fNEzsI19Bf+0xZunhf6qxjNLKQeD6W3zrTSbTN3EG1JVACQwxVK
	 fT+CHza9qCNgAe+lUVRZ55O422dTSCgAADUFbIyJEx3BUxdqk45FZvL+6rrINc/YZUvbZ
	 yjvHgIOs8Yv5Udi0YFIl7Q/e+/MnuRVNCmTe6N9T2d9Jr2hYR3mbg1lug4EM1B3L7wB5z
	 0ncDc12417AielSjTWXzQ16rNdxKJGveU0Xosc8iQeeJU1YwaB+FAjPgbTbT4UWrVEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089921;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=poXvkgfwIVQq6SifDT3YpC21hbFXA1v+6PbPPn5KARA=;
	b=YFjyetdMtM6pn2UhU8fkX9wBOObBrqmZHJ6l1wlvkPx39UbnWB5kjO3fQLApw0oSbB0L
	 NeQD8rw/e16AvR0+Dwte6fiuamKNu4Ok47g+m2EnP8fVSqS04WmFNOMwqM9Yl6ZsHpp+3
	 hnP7vmSWw9l6FAze6iPCsQw5NgeWNBgyH8MexMix5Zr+DjN8iGfbP5Qb7q4Mu2DFEdX74
	 KPTgfMeB8updeERClAhMrRFhB3eD4DSvcHPXqCutTFLja/ud19rF/G0NQ64JBzjEPjaXR
	 hdoPWGZBJnM+fmLJbGr95VQYnxRX3jb+v+kYkhMru+ZtLkWNeapDwzoCkQaqismN+Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmVTSSHk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20460606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 01:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmVTSSHk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D98A1F00897;
	Tue,  1 Dec 2026 01:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796089921;
	bh=poXvkgfwIVQq6SifDT3YpC21hbFXA1v+6PbPPn5KARA=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=TmVTSSHkdgmF0BX+54KQq42Rn8cZpdVjYGs0ADYdrUDgqDKjaQtdFfCPmEi+WPCxn
	 sC7yxsHHpGDIb74+ztnlopTGcAjMWLLnXcLx0QkV3Rn6wvi/HBdWIFlC1YCCrs4vB6
	 jXZDU11JEZgShAUZ7tH4GnSPBADfM6FN248k5I0GFWSlhTK6sOWtx+5xpn7XXKyr4q
	 9rTFAy2SuPyrIvnYM63w3mO5W+y67RP9d1LnCXcawWrId+kgoUZ3q8vXwNQ+3ASJ9e
	 IRobP3Bd0uJXP7JcMoiITD2hrB5o126UrolBkNvX4mlCGj7t3gEXHG5vEEjIZmk3h5
	 JvG/bPLg8wBQg==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.phl.internal (Postfix) with ESMTP id 5A29DF40066;
	Mon, 30 Nov 2026 20:51:59 -0500 (EST)
Received: from phl-imap-02 ([10.202.2.81])
  by phl-compute-01.internal (MEProxy); Mon, 30 Nov 2026 20:51:59 -0500
X-ME-Sender: <xms:PygOa9hf9esFqzzWzOFq0wAbHib-WA1qNFpRwluj8manmiQefpnHsg>
    <xme:PygOa82yRHKXgTXRiJssDzBvi2gv7iFQlgU_FsH4uQ1w9MCNrrMdoBEX5CyXTzR7e
    yUtGLhofyy7IBKul3KmGrIJAhMTsmWLiZP0YOErVguoyxw8u34JxbPY>
X-ME-Proxy-Cause: dmFkZTF6ZmCU+cUS4Q3Bu9uE36/Y2VinXUYknSoyIwYfhgXYfpEY6+OvmPJy+xcypbWS1l
    hA09ksVEy8JzntRqltXV0pT08TWUdDcGWJhnW8CZtXU8m6IbFtQpNPJ5lvN8fwYGCzM7XR
    DD6ypWtO5YE8I5YkyehILD+O0hMy5LZo/wf7uHWBERDzKRCWn9POu56/oCA//R9e2O9129
    PLypd0zgzz31P9KW6hBZmSxkjfTWrRzShJmxsJMktdJPlbOeemknkIurhyD/kol9YEnB/s
    AhvlU22q2z2K4aCSz/NsVGDGiU/L5OIf5YYOcDpxiH75fvsUOzeenQ7H800AdjYq6XBOU6
    /UW13nJfr/gCx5AmpmtRNEvtO0s6UzR1aBreaQBsSzXlPYo2UGnSjgDPBTTlby5/BjxN+y
    ych6f8AcxbYivIQGGG0kep8qHSnO1GBQX5V1+uwgJAxwr0a1LXJSUAExEiUmMMB6Hm1p5N
    aVExP+LSucA2EPUIS8iPxAzPgXWxybO64kXd+HBVlZ6SdlcaEOmsuqvagyNxAuJqd6uoTV
    JC6HRvqwMGHg+5/sLg50sngAOpHAUmJjN+qJSuN1YyrM56LH5LKgrnxsyPVajtSuuHIALN
    pWJ6e9xufSB7n8qRNrsy30LonTIu0e6yQxJ/925A9dHHgf1tb6y8GkFwnbfg
X-ME-Proxy: <xmx:PygOawEAvdIdONz1TfOOvpBXLyhJGy-Es7fJA9NRseA8EJf3bZ2e6g>
    <xmx:PygOayGCjgQKxg2pcEqOyYZKGeKjVZBaSABR20E8vgJE3dn177XX4A>
    <xmx:PygOa40totgid_L9BsyvkTnZnFjcffywVWF9y5DeWqSLRwIMA8VP6g>
    <xmx:PygOa0eqEJilcgGcFCztXMM3Vuoa8W7O6raDqilCRmYBne3YXGvWzg>
    <xmx:PygOa6IJP9-jlZvSu-fAskSXwCuA5eejiCmPiW8xeKgBdiWpkdyBKAKQ>
Feedback-ID: ieff94742:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 3B577700065; Mon, 30 Nov 2026 20:51:59 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ASYrBEqabBfs
Date: Mon, 30 Nov 2026 17:51:38 -0800
From: "Andy Lutomirski" <luto@kernel.org>
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
Cc: "Alexei Starovoitov" <ast@kernel.org>,
 "Andrii Nakryiko" <andrii@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "Eduard Zingerman" <eddyz87@gmail.com>,
 "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, kkd@meta.com,
 kernel-team@meta.com, "Dave Hansen" <dave.hansen@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>, "Puranjay Mohan" <puranjay@kernel.org>,
 "the arch/x86 maintainers" <x86@kernel.org>,
 "Linux Kernel Mailing List" <linux-kernel@vger.kernel.org>
Message-Id: <a8747fad-07ba-47a5-8ae2-98a51b6c5a53@app.fastmail.com>
In-Reply-To: 
 <52249df7401e63679e1ec5c416ef9b12d3ad318c.1795834380.git.memxor@gmail.com>
References: <cover.1795834380.git.memxor@gmail.com>
 <52249df7401e63679e1ec5c416ef9b12d3ad318c.1795834380.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 2/3] bpf: Treat __iomem pointers as scalars
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Fri, Nov 27, 2026, at 6:53 PM, Kumar Kartikeya Dwivedi wrote:
> A BPF program can read a device register with a plain field walk. Given
>
>   struct virtio_pci_modern_device {
>           struct virtio_pci_common_cfg __iomem *common;
>           void __iomem *device;
>           ...
>           u8 __iomem *isr;
>
> all of mdev->common->device_status, *mdev->isr and
> *(u8 *)(mdev->device + 4) load today. The verifier turns the first pointer
> into a pointer to the struct and the other two into untrusted memory, and
> each load becomes a PROBE_MEM load. The address is mapped, so the load does
> not fault and reads the register. Such a read can have side effects: the
> virtio ISR above is cleared by reading it.
>
> These pointers now have the "iomem" BTF type tag. When a struct member, a
> function argument or a return value has it, give the program a scalar. A
> scalar cannot be followed, so the three loads above are rejected with
> "R1 invalid mem access 'scalar'". The value of the pointer can still be
> read.
>
> Programs that load through such a pointer today stop loading.

This looks entirely reasonable, with the caveat that it should reject a reasonably large class of problematic programs but does not reject *all* problematic programs.  I don't think it can be the basis of a sound static is-a-pointer-in-bounds verification.

--Andy
