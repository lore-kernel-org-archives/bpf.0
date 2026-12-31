Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749647;
	b=ON5vNH3AK9KW9Df0jiGwJF0G6WPudituNRpkPaXMNuCqn+ZvmfF/Zhxbl60qoiGyaTot
	 rWoCjfaO93tkZIfhWRKEBvghRmWISN3MMBXks99TTUWWUvz0/dL9lu7ptxlZQbMJxcOAe
	 oiB60tzOz6Qy944iIHhp6WonvPqqNTMjT4mlS3nvr3HfLymlNnA3GRQeuAKftkbUi7CcC
	 YzP0GODwCCKpTYYNU85dRKAmZj3ca+/JnKtchLGzrc18E/zhqwhhf3q/Z3fYfB7Mv5Z6z
	 i88iElZEOpkcfZ3vnJQywrcGj30tLvXmDgtdVlYYF/Q7u7wxargNkThqCfQhVBU7NHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gsbDqqIBwR1DWXq6vNiXC4NwyeMdHYAdfuD1pFNRNE4=;
	b=cKkoqlBxKahcwUsd2SZ4uG6haFmDxwSg7UI2bgRJI5USJY35XgTlyuRIHkDjwXFtwQGQ
	 lbGt1k6Qvb0kHNrFpfzcUufBQ0VtcQglOKR690ekDs6BEKQOj5hG/bCLICVKlY8WYQYfM
	 CxACONqPy2/7fxlywScx9QEx+gYYj/ZHjbhlcEZpgVNITz3Nq0DSdgekKnZPxW5xkxuh0
	 sqRBWhzHXD3GFjZQmHv49cnF66GwgjooAI7hIpIjJnGlMDcJ5ykW1bf9AG9VDM4cbDTNK
	 h7d/9441V6SkE1ACK7UftSvQznixOzFE3aDQ34CKAB/0a17X9YojoI4t3d1MK1nHn9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=TiDxoKvj;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2671C606A683
	for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 20:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2671C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=TiDxoKvj
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so1179045e9.3
        for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 12:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798749645; x=1799354445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gsbDqqIBwR1DWXq6vNiXC4NwyeMdHYAdfuD1pFNRNE4=;
        b=TiDxoKvjUR1UYllhY/OYXBA0S/lVuqFYh0WKAvBIXR3lbrX8i2HxBeCLPCmmbFgFij
         DlEregck9n0b42U1N8Wp/gsfcfXo6vxyzsAxL+n4MKdL7zAlljCxiWbZ7ej8h7H6Qndh
         ci1TeQeb5xrlC89rsPI8uFAUYk1eBudLBz7CqjgGTxQW8Vo1aAcDlfIb2vLGPl6EZ866
         VzWpfnGwenrh7TfhxXrQ3AtHLV3cqGPY5p2rx9ywnH9Pz6dezzr3lcjAY2z9pa87wWjp
         Wm1gNJWZWc9dKinPSWy/SaTMIHl/mOTLulWzEcu2Y9cXQ4ziDBGRwsw8oZb6//pjb/es
         tL2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749645; x=1799354445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gsbDqqIBwR1DWXq6vNiXC4NwyeMdHYAdfuD1pFNRNE4=;
        b=hkhdMn/h/UCKMJgx3ji7wAfrFXysS5sP45Zu1AE70gJyJMGgHsIe4BieV2vChaWwTE
         CtZRw9Osz9RK0j94EL3V/iLXLvVSknFqeqUbVT04BU+W8ihbOSznatKGUIcPRYln4NMs
         RI9eY/DPML0JBQc/CDT+3D7Ybm0osg8qZ680TaC0FrsgYDkZTKCEompAjuqKNTgQfUAv
         LYNV249MH5IdXgSsaY83II57vUWIYt81YXaA5RjQIzGN+TYOUIbXI9WJU1qQ1ESSlLVQ
         ALTqbHhxEI8ee66/KHv9ok9nNBBB0CXuxrRqJWaUWGsAeFxXJwgQl+xYgMx8tJ47Xr8b
         VLXg==
X-Forwarded-Encrypted: i=1; AL+hErGq+3wThnWMiCgCFxmN3n4hxAz0tg3wxRBEYdOCFvuXET0s5JAfvakF8XuSzeuoVYfjEUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLEYx91iJ2rIuCQiMKYb9YoPmnKDqOG/0ltEtH8UOR6ENG6VIa
	9jqkcDr0b0Ja8RRjbdzCfOcet8o8QJFq5c1KkqW/XcYOlVLXErtXO6zdtROXViUVano=
X-Gm-Gg: AZFdTZcVBA0fev71SHL+P6RnBkXenrTZ+n3ML9/bheIEfAkINRNZ1YiDsYfAqWMiMW1
	wkJP6Js/tyuWf8zenly7xirXUPyEUl/UPLJ2bmb4MluACrnCFvmyL4QgvckniSKGVnQ8JpftxGt
	FN1oWK1ORQNydJ6lMdPAwviW1lX0q7CFPXjTjZfAIIXahjzkL8zDONKdx8NMuLoj0D1ShJPEn2B
	FNwFlLdkyFrSyq0vVybTq3TKqPuHQAI+FRBZfMKWrqG6vmkyZ8Q1Glyc8rXhLqe9p/8s6ondYOH
	DP4eqY8RKbG75+Nq2OFkucBLxSusupRbjtLHUDCe2MulltiG1wYNmTgtyivGIXJdXKWTQzuhGFG
	rbwi4Pqxu79nJlonbBpnOeUZCGN2FPoi84wpZniv+Q/w5V/AGrr8Reb2nORGK7yTpStiW7WDuAa
	MOlgbzWrpL/kdL8gAdHrip6qpFcLBr2lCeWqzXXC4K1uZeS9VHWpzVjuEYF6JvbgYxGtr6gBLXv
	i5ApM16BAZ2z2w79ewnDNj+QEiG0ZqCU5aIGuLh9KS/GXeGyUT3y8F+SZOo0/zP8UipqiFbk/XV
	aLyjwYKuClg6m1kOFUpSK3KzdAqTSdsTxOF9nR9j6g3tbwop9Ox95Q0=
X-Received: by 2002:a05:600c:a00e:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bdcf8be546mr480945485e9.28.1798749645147;
        Thu, 31 Dec 2026 12:40:45 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm600930165e9.0.2026.12.31.12.40.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 12:40:44 -0800 (PST)
Message-ID: <30ab1e17-0597-4276-9c9d-935571c2e83d@blackwall.org>
Date: Thu, 31 Dec 2026 22:40:31 +0200
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: bridge: orphan a prefetched socket before
 forwarding
To: Nima Shirzady <shirzady.1934@gmail.com>
Cc: Ido Schimmel <idosch@nvidia.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 bridge@lists.linux.dev, netdev@vger.kernel.org, bpf@vger.kernel.org
References: <20261231153734.410780-1-shirzady.1934@gmail.com>
 <fdb63dbb-05e3-487a-bc67-eff6766707bb@blackwall.org>
 <CAPHwvGOKPrLfURF1jOge4Y=r8unWVCfnzmZcKjfDLF1whTN3sw@mail.gmail.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <CAPHwvGOKPrLfURF1jOge4Y=r8unWVCfnzmZcKjfDLF1whTN3sw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/31/26 18:43, Nima Shirzady wrote:
> On Thu, Dec 31, 2026 at 7:34 PM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>> No, this is *NOT* a bridge bug! Sprinkling these orphans in various
>> drivers is absolutely the wrong thing to do. BPF sk code has no place
>> in the bridge whatsoever, this must be fixed at the root of the
>> problem, go and fix it in bpf_sk_assign. You can check my bpf sk
>> reference patchset, it can be augmented to fix this too.
> 
> Ok, the root fix belongs in bpf_sk_assign, not in the bridge. I'll drop
> this patch, and I won't send the OvS/macvlan/nft ones either.
> I'll read your sk reference series. Do you want me to try extending it
> to cover this case, or are you handling the root fix there?
> I have a KASAN reproducer for the bridge case. I can test your series
> against it.

Feel free to take it over and finish it. I'm between multi-user XDP, covid & flu right now, so
my hands are full. :) In case you don't want to, I'll pick it up later, but it will take me some time
to finish my current tasks. Note that you might have to go with a simpler approach and always
take a ref in the beginning. Also there are many special cases (e.g. GRO clearing skb->sk) that
need to be carefully taken care of.
Please let me know how you'd like to proceed.

Cheers,
 Nik

