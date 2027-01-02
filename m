Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798879469;
	b=EaM8jL8EK25WbJlrc5yzwHTHK2Wpbi0DO6AoJwqf9MK8+jqfMGqqemywZpOnmU3z8QGM
	 OQea92Pwlwgl3drJT6WfrL4mTAcdddgg7wmKznOp2ySyz0YitLzvtfyP0E/1zwN9TSUva
	 ujFqKqfnc9E0usDZpq4ifN7V1uljvv20K5ljVC4AwiCbfXNt9verCHOyvZAMczsCzolhi
	 atg8gTzLvPY4uPKcRPKC1KgAGy00t+ZDg5JFnlrMi68SevOUqK/FHRcgRESMvdn/0kAPL
	 YCBzIb+G93EtWIE0huxjxhmoICgcN+Dqt8rQ3G5M3sKvZsju1v7E4LTOqKnpqv90lqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1u+2ysDJjDW5JlTkl9dYuPHJtj+0G+o83jBMo4ltirM=;
	b=pZ5jhBNBcdRvme/oSmcsaEwvuVhiPppcCuDbmF9QBGGufLbJA/fqdJyWOUPtrAnjPzth
	 cFQHy6txYF+KC2KbdbJ+JegLE/oAYVgkc5m0K2ITHzcY4AyW70uon2ELWme23sNn4vPyd
	 3ePWXQsSAe5RMVMUvyB/HscIX1drW+V31ovmMJwhHLwNljj1g4bcDjcDScrqpLABpFKgv
	 gn29mpaqgcVUZEk5e+n+ng485fZ6CsC8Kwvq31vc44quphiBWUhLyqU1wI7ongpnRozEE
	 pS8PwUgkLtcJq1ZUx+NeIcShYZM5M0ynSBuO7QfWg8yttA5sYD2LuacMab05WY3d3dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=FhrDtk+b;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E40F606A31F
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 08:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E40F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=FhrDtk+b
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so62173125e9.1
        for <bpf@vger.kernel.org>; Sat, 02 Jan 2027 00:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798879467; x=1799484267; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1u+2ysDJjDW5JlTkl9dYuPHJtj+0G+o83jBMo4ltirM=;
        b=FhrDtk+bc2nWbJRg5PuUgtMxwK3DvWJrqtBZrKA1B4lCGOrBDMxtEBusY4GC3cJnhG
         w1/DYGgwJojxxQKbKkYI1tdbKrcnsblzXD6V5sjsUdnJFPXacybBna2AGhJCEBUP95WB
         oKGMdsVDRHuRi5fS7BoGtqOU7ancJKv1NgE9HgQ0pxL8/niv2Y9PlzroXcqeIqxp52fe
         iKM4ypZz+2W17ICMRYppGL8yRdRIuW8SRr0MOsOcRWvUdiLDpgTQgAwJ/S7Rq5UlJ88p
         MqvqvvTFrSRcayChEA1gT9r5cryKZWLHZP/dX5dcezmvr8XSwq/NakWCZFck2CcNOYto
         hSAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798879467; x=1799484267;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1u+2ysDJjDW5JlTkl9dYuPHJtj+0G+o83jBMo4ltirM=;
        b=ADlUZhTujLWCW/g7qvlGzy/ig2mX0vWQuFyCrmh5VyQGAOwcGZAWulTlPSrUQMhV0v
         cU+Gz5LnB01n/Jp246ZVloGU5Vl6MpTLHUcFh/Hc3R0R72+WtryAsFcYEZ1tUqAf5Sw3
         OHcLhQR0/FTt14NFwS0cY4Iqb9i09mAGxb6R3C66tspZw+Y5nit5lIkTAIKyHjoHhl+i
         nGJIrnQAKnDnRWNd8Z+WHnMf69NbZzx7nmb0X33v7oZpG4EqYf6EEH/BazAiAQJ54JXD
         S+2DdZRIfX4V+rwqGEN+lN75wfWKnXhkcmEzTTKqe9DcEqSU5enkVFfB/kwR6kjJlhtM
         do0Q==
X-Forwarded-Encrypted: i=1; AL+hErGp7tbMcZgE927V7PNRIWfWbmEmPiPeMvwPeBDKkEoDGYgO80EmMpK7IGnVPjTsXzagsKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHnazAt1EoGn+NbfgDW//ybOL1Wd1MsFzzFtGAKDueKC/uHGRZ
	iFevWPsXEJiil9i7n+W0ZnioSDiia5nBK3d3xei6unyJxDMJDLyQlrp9dRpGiGB1fghHbs/qTbU
	nf4/t
X-Gm-Gg: AZFdTZfu9HryY1MYx09PspBAItrGr4roKzpDAdCxOdr91l+4+FSkmTwddxw7EK1NnLS
	PniCmvoZ8FE0q0ODf19/lMAE9mx2gNIaQqO7ABWP9lrl1hoB/xqY/NWLDCLGtqmNzfuIeIczqK/
	zwJpOe4EACX/fKE/sksS7KTdCfU0aSseXtJXzkUHiIw6UUklC50HiSrF08STG9yN6t2+0DRz2Gi
	JBJEWUQg0eIsivHE8N8Yyy+y6TGZ7hgw2ONjb+zfr0HsIsNySHdHyiQvfHHA9xcQee5RBU93eRp
	stHLC/6OUFtLB+rnIgmYVhmSE18XIzM5xiRCdY4f8rK5f/71cHBxcMLqYFHilGArFS/KhpjcLvU
	34KoNtZdrAc2arvetzB9VHcNBdJ80GmkHRnWgvZ+qudvcdZoIp7/e6HIf1c7ADJd6rFqTT8Ejpy
	Rjuhg3NYTQARnS6/92XhazjYqvDDL1vE+mKagoYYehJyLzTb1HwVNMM/1rfjksBLZhoA6GFTrkq
	Rc6X3v/6xBp1bd+icZgVzzHUa8GpZhCuwXXThWRuD0ZafR/qbbTrsmMifvmEs65Eq673LFjcrtD
	kWQIFvxqPn4EvWQ21yMc508RLphvejoc6WVU67ea1SwoDJ4vH5+7eiX5BZKZaqi9JfW6xt2hzea
	UJcnUo3UCbhaIYAizdd9d+qSg
X-Received: by 2002:a05:600c:34c3:b0:4bd:bf05:dc7e with SMTP id 5b1f17b1804b1-4bdcf85b852mr525590955e9.2.1798879467085;
        Sat, 02 Jan 2027 00:44:27 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm920337015e9.1.2027.01.02.00.44.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 00:44:26 -0800 (PST)
Message-ID: <e2c29be3-9463-4311-bd82-a55720c1bdcc@blackwall.org>
Date: Sat, 2 Jan 2027 10:44:25 +0200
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
Content-Language: en-US, bg
To: Nima Shirzady <shirzady.1934@gmail.com>
Cc: Ido Schimmel <idosch@nvidia.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 bridge@lists.linux.dev, netdev@vger.kernel.org, bpf@vger.kernel.org
References: <20261231153734.410780-1-shirzady.1934@gmail.com>
 <fdb63dbb-05e3-487a-bc67-eff6766707bb@blackwall.org>
 <CAPHwvGOKPrLfURF1jOge4Y=r8unWVCfnzmZcKjfDLF1whTN3sw@mail.gmail.com>
 <30ab1e17-0597-4276-9c9d-935571c2e83d@blackwall.org>
 <CAPHwvGPzKRy1Rhwb=VTj0gdO72jBB=D11BAF_BmhnvjUrFczLA@mail.gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <CAPHwvGPzKRy1Rhwb=VTj0gdO72jBB=D11BAF_BmhnvjUrFczLA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 31/12/2026 23:13, Nima Shirzady wrote:
> On Fri, Jan 1, 2027 at 12:10 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>> Feel free to take it over and finish it.
>> Note that you might have to go with a simpler approach and always take a
>> ref in the beginning. Also there are many special cases (e.g. GRO clearing
>> skb->sk) that need to be carefully taken care of.
> 
> Thanks, I'll take it over. Get well soon.
> 
> I read your series and 7ae215d23c12. The listener ref was dropped on
> purpose to keep bpf_sk_assign() off the refcount path, so always
> taking a ref reverses that.
> The borrow-then-own way has a lot of escapes to cover: the redirect
> and netkit ones in your series, plus act_mirred ingress and egress,
> the forward path, and the GRO/clone/time-wait/syncookie cases. I think
> it's cleaner to just always take the ref so none of them can be
> missed. The cost is one ref on assigned packets, mostly SYNs to a
> shared listener. If you'd rather keep the no-ref fast path, I'll
> extend your borrow-then-own series to the rest instead.
> 
> Which do you prefer? I have a KASAN reproducer for the bridge case to
> test either way.

IMO always take the ref, it's simpler and fixes all paths at once.
Please target bpf-next with all of it, it needs a privileged program, an uncommon
setup where the skb gets queued after the assignment and the socket has to be
closed meanwhile. It will be a harder sell though, you'd have to explain well
all necessary details (the many ingress/egress paths etc) and motivation why we
need it. We'll definitely need more eyes on it :)

Note a few things to take care of:

- Dropping the sk_is_refcounted check in bpf_sk_assign is not enough,
   sock_pfree and skb_steal_sock do the same check on release and will
   leak the ref. Take the sock_pfree_ref patch from my set it also has
   the needed nf_queue and reuseport (inet/inet6_steal_sock) changes.

- It's not only SYNs, every assigned UDP packet will pay for the ref
   too. Please mention it in the commit message and add numbers for a
   SYN flood and for UDP to a single socket.

- Leave UDP early demux alone, it uses sock_pfree without a ref on
   purpose.

- bpf_sk_assign_tcp_reqsk borrows the listener through rsk_listener, so
   it needs a separate fix.

- GRO clears skb->sk without calling the destructor so that probably has to be
   handled before the skb enters GRO, please don't add checks to the GRO
   core. gro_cells is already fixed by 7a3ee12c2009 and veth is fine
   because of skb_prepare_for_gro, netdevsim still needs to call it though.

- It would be nice to keep local delivery fast, maybe you can try a
   no ref path as a separate patch on top: borrow the socket only if the
   skb goes straight from tc ingress to the local stack on the same
   dev (e.g. no rx_handler, netfilter ingress hook or vlan tag) and
   take the ref otherwise. I think it can be decided in bpf_sk_assign so
   other packets don't pay for it, but I haven't tried it and there are
   probably more cases to handle (act_mirred, gro_cells, xfrm?). If it
   gets too complex just leave it out.

Also check that the sockets actually get freed after close, for both
TCP/UDP, with and without reuseport.

Thanks,
  Nik
