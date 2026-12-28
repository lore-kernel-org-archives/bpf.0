Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496651;
	b=UbbgHt/aUgBCtbMjK4ET38vTN23FZQ+5teuMObX8gcnXx299WRc04Z2upfqhHW3rmjby
	 WF3Rtl2v1S/vI96c5v7xLRjoqgKGQJNT67aL5lGVxl2R7ObKA+8M+PMZgo8R3gH12Gdp7
	 /4V6etpSVJo5XQDBWH2gH4G6vCKlglI1XHOFfWkg7V9qmJnmZMxZsIM/m56PkcqFjQVx0
	 1tl7JmoPcJmNqqcUBUAesG2cjhiJok+Li+EqelXj/An3epYxn+5Yf1SjtBnMg5LVGZHZq
	 1xL2jc6Xas29RsASYF8EmA74cMabdebzB+cGm8vlaah2bFU6rUQZQVwhf9UGIz3c/2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496651;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NK+/S6obBrEAlhLIQxVZ9dse5lni9CYhuzAkoBQi8/U=;
	b=mzfCB58MIS+330+eZXmg8ObPK4PopjZUcYTVUfnnPIXTSBFx5eJ4QxobOOE8/E1mPExb
	 fDL8kr7NZ2ix/Xqs0jTXsNc5H9KYJ6U/6yNZLKj8UXB+GQAU1hm627eab/DVjhiaq1x7+
	 zRBdOVlOr1zBzuwPpLsHmqpTDZxPwiqfnCyNpK0XzPzPnr3c1EKTmYkEvNQhEKxj1RDDg
	 gfVCpQK50IzPHfnuv0MaXHukvPudSHnHgT6V0ADLyzxZAbY+iLV3w0zkn++ZqpK320md+
	 HDoEV1TfO+o8bRpCjAgAS6/xAR9eN2wMQDGmIsjTWsiatM3Akg89AGfsooY7pCeo76g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzZQQgvU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE3B606A31F;
	Mon, 28 Dec 2026 22:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzZQQgvU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 643B61F000D9;
	Mon, 28 Dec 2026 22:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496651;
	bh=NK+/S6obBrEAlhLIQxVZ9dse5lni9CYhuzAkoBQi8/U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZzZQQgvUxCKT6jdcgTUuMA2JuPXk7rke5GUex97TN0i0CCJTFb1RNxb7ivB/s6TvE
	 DSfcpp787X1Btw6ANYkEqBNJRw+udbLsrcn2Li7fD4Fn+XW/kQZe4AgKZ6V8EL0y8D
	 GezPIzCrQdX5XTsrN8ongLw9xjJmm6u9IOuWlYRpK172G5BHrUEB3Tjcm1p6kX6T/S
	 HFQqZfo+zIMEFsEp0fAbwNuIqKpFyNlIWZ11d56rdm00CC+C/zlVvQ/9sVm+wyKj8o
	 jSYO2u0tJ4ETZwSYlHsEOfVvTrg8P0pJBy72mei/WyJ32YHGm7gRfIqEO7GpFn8v76
	 Q3MN5fxzLrAiQ==
Date: Mon, 28 Dec 2026 14:24:09 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: Lee Keon-Hyeong <leegun25@proton.me>, netdev@vger.kernel.org,
 bpf@vger.kernel.org, Andrea Mayer <andrea.mayer@uniroma2.it>, "David
 S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon
 Horman <horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel
 Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi
 <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, John Fastabend
 <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, Stefano
 Salsano <stefano.salsano@uniroma2.it>
Subject: Re: [PATCH net v3 2/3] seg6: fix transport header after End.BPF
 decapsulation
Message-ID: <20261228142409.4364e851@kernel.org>
In-Reply-To: <azIeL5JlHHRAHGet@fedora>
References: <20261228163024.2263747-0-leegun25@proton.me>
	<20261228163024.2263747-2-leegun25@proton.me>
	<azIeL5JlHHRAHGet@fedora>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 28 Dec 2026 16:30:39 +0800 Hangbin Liu wrote:
> > Fixes: 486cdf21583e ("bpf: add End.DT6 action to bpf_lwt_seg6_action helper")
> > Link: https://lore.kernel.org/r/179789762672.3133.8399021972368326013@kernel.org  
> 
> Please use the `Closes` tag for the report link. The `Link` tag is added
> by the bot for your patch link.

I don't think there's a hard rule like that, Link is fine. 
Closes is a pre-AI attempt to automatically track when fixes
appear in the tree. IMO it's unnecessary burden on developers.
