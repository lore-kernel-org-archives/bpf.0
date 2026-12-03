Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.166
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796284685;
	b=r90CQxmzu9gZEBxtH4mV0VUqH0ijEJAmsK4VROvtPD3gTue/ugKTR2Wz89a1ZIgblHZE
	 YB5SxddFrz0D+6rHG8X0u3RuyxLWW9LOY/j7Jj7GmmLpK7Iro95H8bMoawZaMNwxyc/rM
	 i0oaF82bbo/Uoq/7wwEZjHrknVzIseeRpBE9E/QR0ItrgVpoxREPeELpDXqyHkiiliqVq
	 nvEIvXT8QbIxph5ksB06ZnyYtzklGUINlE87vh+Uoskc0V+sargU5rHKg8rDAdsAp9hdX
	 kkPsk4gFA+bKaVkPGK2PJ64dDZzxnykEm7w53+QdL+XmHyUZiasu8QhOl4xhcwbii2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284685;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=kwhsOuT8YXtCAxicSHqBqj2gM5nLhACY+P7XlBWInUY=;
	b=b5SuXdfQCO59qDxp6Pk3YHW2lgF6F8nq/BZqGXrxvEas7FqGH8bxplvQ2kdUkACs71O+
	 Q9AGXdgPb/HCBb6qW77JAMKptBVhsL7Uz84t2976OMoRBNmM7S8aV7unHOjvs9OfiUzbR
	 AUF+Ql0eewbnRK7O/eMMLsSwqeazslSMH7QRNulaDchy6ELW5TGUclUKMlPid1mgyWtLL
	 OMBEJNpxrRMwQoZ0yqke70q9EVWQQQPIjg8a2zUWz3PNa8ZjZULq7Hu4sf8Psz/ioBxvR
	 XkknNq0UhZ/sADC2wPSFS0Er5d6ivi8Cl0YQfVqCUvDT3jszyQS4d/EpQRfmupIIzsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eldare.de;
	spf=pass smtp.mailfrom=eldare.de;
	dkim=pass header.d=eldare.de header.i=@eldare.de header.a=rsa-sha256 header.s=dkim header.b=ml03W+2W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.166
Received: from mail-200166.simplelogin.co (mail-200166.simplelogin.co [176.119.200.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CCA606A32C
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 07:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91CCA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eldare.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eldare.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=eldare.de header.i=@eldare.de header.a=rsa-sha256 header.s=dkim header.b=ml03W+2W
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1796284683;
	cv=none; b=jMU0l0cDZl0YpMOyIsIZbxYsn3b0sPvoC9xbIQWiIbtl9eXRGjZV/V+I0LnQaWNIr4yCpO20FZQlVzyP3uLi/Q3MQUUBgp8n6AXThXbULLSbUqPls0ANYTMz4AxdwHHPkP10uhlGVNwak/UqcQYHWR+MDf2T3oZ+f7aVGRzRkIt//NtwwZcXvQhEMxsrgcRNj1XMVLYcfq8C8PLAluXf9742KZJCUQ47UE54R04VUNd1O5UrbXoLHHOVKnkGrz/0Onyf/VSf2uriijOamtGh2edsVZYmVGUc7sCifC8t97rEqt1vllsBlhPZYjO30cSP7lY3nIC8s6S7d8+SIigfiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1796284683; c=relaxed/simple;
	bh=kwhsOuT8YXtCAxicSHqBqj2gM5nLhACY+P7XlBWInUY=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=dRSTWMfQ+2oS+rb5flzx20TRSCvBoqS89XTuvIuR5CDe7fFlHLezv0lc/+g8vfMKNOb8PHgx4rxp+MouQnZMnGDLFslc7GTJNMaNmHDir8FYFcAHrW3A2O3iVngo2WWLLlsuQiubLUgGydeu1rEFKdNTBQky7tcOVz4QiurlgLwHmBG2XTOC0TSVxjl4noI0c2XWlndNFjqjDFkIt1u9Vjra/ZMWqF8N3cfNY0UtzL9JMJabGnVSn739/DbSVZvTh2D3NvC1EsaMj81Xu6poYp8OYg1qctdD2oUIh+tiyHgZ6luzRk3TK3D1o57QIZckoZyBI3juTA2KqmrLhJbVHQ==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eldare.de; s=dkim;
	t=1796284683;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kwhsOuT8YXtCAxicSHqBqj2gM5nLhACY+P7XlBWInUY=;
	b=ml03W+2WrgKxxVHXLCkiFRCp4gZBb8YRfNCyOnya27eKsVtlCPqf/BRKzIAMDYKzDdoeGA
	S0fnRn/PzrMrtcWY4KuX8Pau+tgWl591n2tqPQqqC+c0kuQFGPDwZ9dx9Clmk7kiQuHXeB
	qXACgSsCeSEamVPrOYTRWohJ2XOXugE=
Date: Thu, 03 Dec 2026 07:57:55 +0000
Subject: Re: [PATCH net] vsock/bpf: do not count psock->ingress_skb as data to
 read
In-Reply-To: <aw_g9_8PNUl6BI8o@sgarzare-redhat>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: jrmmhm.kernel@eldare.de
To: Stefano Garzarella <sgarzare@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>,"David S. Miller"
 <davem@davemloft.net>,Eric Dumazet <edumazet@kernel.org>,Jakub Kicinski
 <kuba@kernel.org>,Paolo Abeni <pabeni@redhat.com>,Willem de Bruijn
 <willemb@google.com>,Simon Horman <horms@kernel.org>,"Michael S. Tsirkin"
 <mst@redhat.com>,Alexei Starovoitov <ast@kernel.org>,Michal Luczaj
 <mhal@rbox.co>,linux-kernel@vger.kernel.org,virtualization@lists.linux.dev,netdev@vger.kernel.org,bpf@vger.kernel.org,Sashiko
 <sashiko-bot@kernel.org>,stable@vger.kernel.org
Message-ID: <179628468236.8.3720263822159590406.1829255724@eldare.de>
References: <20261201-kup7-ingress-skb-send-v1-1-54ae8d4bf0a7@eldare.de>
 <aw_g9_8PNUl6BI8o@sgarzare-redhat>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1829255738
X-SimpleLogin-Want-Signing: yes

On Wed, Dec 02, 2026 at 10:15:32AM +0100, Stefano Garzarella wrote:
> IMO this can go after ---
>
> Anyway, if you are happy with that and net maintainers like it, I'm fine.

Thanks for the review. I am fine either way: I can send a v2 with the
discovery sentences below the ---, or they can be moved there when
applying, whatever the net maintainers prefer.

Jerome

