Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612648;
	b=eweWHXFZtRjn9KhK7LkhmW1yGkhg3lZ+GtC9QKi5mMXF7u0aQC8lX0oCGVLF01Js/Ppc
	 ge9tSsEVj+HyQ34Kkz5pBiVlZXvM6h0AFMqrLL8lVar9rf4AlGidfZpQ7NuAr3mapAYC+
	 8u7aaKsbv+ogMXwX4k5rXBEzcnHhn0QifiDfEH7KZQ50zMaCl9YBa8omw/P56p5q8kl3a
	 8YghHXeFLJ/+6CkkVqXrO6W9sj80j50YOEq7FL8k3FGzqGcNrMwdjHfB2TEQmxKMPWeoc
	 kNERZsBYWXx1dMcgj5QjYrX1antWLxji47e2YUcQ3v/8AwcL5xfoAh9I+8VIS1qIL6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612648;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NyZ9iczgPMSX55PCz6sJsMgTcZa49mHF/qXTvM1T0UM=;
	b=t12UJCRjT3aiCzV1YXC3ZnybA+8MAEmzpQJ5v5KQempCmYksOilvc8vBmlDo6Gr0w8hf
	 X3DNQx/o1gAEofCMet6j/rdyAv1le/hxbdUnyKgs6b+UpYfY6qR2yaDyMGE1u/SwG5enU
	 n9KMS2rX1tHX4tyAL4/RwqmFEdgSExspJ8hcau6zIXcbSfPkjyP8huXHdwuYLV0wmqUvr
	 nALFQ0aReLhP9oaBUBq81hkNCK7/cgSgW4Ec3GNTGh6l6lrhq0wmer6gAzm+hI0OuLnO9
	 sR5XdJrRB4FNdICHifuiDTYxysNBReJ9hOBiWPrAP3dNKctRAXBSiZBPVJHOUTURJCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g4r2h2DS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DB3606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 03:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g4r2h2DS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF1A81F00A07;
	Mon,  7 Dec 2026 03:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796612648;
	bh=NyZ9iczgPMSX55PCz6sJsMgTcZa49mHF/qXTvM1T0UM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g4r2h2DSJgXje5jOBzytsrJu3fR/vcSdDHSzMzt7VCUQjjL36SgL8zegeT2R7ssic
	 fcMOSTZ4OhBZnjS7cL5iOq+0pISpObGEi18PFPv8ONPWueOfUW8lRckIfmqKNiGFvu
	 4WOUHHK/tbvhHQkM96yIAJypHFQch4kTfP43nLeY=
Date: Mon, 7 Dec 2026 12:03:51 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: gaergga treha <xuanzheyu6@gmail.com>
Cc: security@kernel.org, willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com, bpf@vger.kernel.org, liuy40307@gmail.com,
	yigejiang86@gmail.com
Subject: Re: tun: release the BPF program reference when attachment fails
Message-ID: <2026120712-erratic-refresh-3357@gregkh>
References: <CAKW5h4XXTMXkOodpj+DTfo_R89mNh5wdBh=CgiMff=guOp=Dsw@mail.gmail.com>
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
In-Reply-To: <CAKW5h4XXTMXkOodpj+DTfo_R89mNh5wdBh=CgiMff=guOp=Dsw@mail.gmail.com>

On Mon, Dec 07, 2026 at 10:36:19AM +0800, gaergga treha wrote:
> Hello,
> 
>     We found a refcount leak in Linux 7.3.4.
>     The root case it that `tun_set_ebpf()`(drivers/net/tun.c) does not
> `bpf_prog_put()` when `__tun_set_ebpf()` fails to allocate `struct
> tun_prog` (-ENOMEM).
>     We provide a `fix.patch`.

As that can only happen if you are out of memory (i.e. not a
user-controlled issue), this is just a normal bugfix.  Please send this
patch in the proper format upstream in public to get it merged that way,
it's not a security issue.

thanks,

greg k-h
