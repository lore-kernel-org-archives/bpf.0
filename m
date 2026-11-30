Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016488;
	b=vI5FSSNVnWRmCoV/Ti6Wi8VXHlKbbQZJetbxzYc84TERYDPDbBxnvOsURyTEDgZKKAuV
	 XYp8MrjDPNqFJQemXXDYnsrWCNpt/InJMAeJJ4U/OfYWgqbQjY+sVV72Jcbuag5d/aWk6
	 H8dwh+NRZj/Ac+rnlQWT2gB9gM768/zCJwr6lCGPnEddGuOfpCIvgT4BVGYqh39cQHoxI
	 gFHdeySzA8pyTeFX2ShURqCr09r8cV0OJPSgi1NClAetGigz6K0q4yMFzewmtUk2QObvG
	 5/wsDtd2iZFEOGfDBxvVnG1pjvBQcT7VFcKvREp0aP6VPQ4gCEWS81xXLawAVhSODWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=D1GdOwsN8xTjIppwPV5c6f7yow6xqrQ2f7lvehhfMZk=;
	b=cYG5NygwVvLgW5BpyHaW7uMfIdR5BopLuuvXe35IMCBhPfqFHP9r2M4RVrEeP/vl//O/
	 nOllzyDPKMU0TGNkjESmhiEuLuNsQ4PMlXGmNahMtACl15pln7tDRbI7ouNeOB5NoCIuq
	 lmhdHSboATELW2jNIf43DzyzfgZ4dEKFervAyqhvqA3OB0ULHhKK5px7XFZ3DUpicG82k
	 PweTITO/cDTH/kJ0x0Wsbp1OsP7GKCZ+LJJh/LNHE4kDg4rPdkAg1Jll7dOCE+ylxPg/P
	 u5276n0B0JAs9SzQxMizK8Cm00sG4u0HByQqu24wsf2YXFVgxg9FPnkdE9JBEwCinPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qW/YNL32";
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE594606A31C
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 05:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE594606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qW/YNL32
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so4434784a91.0
        for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 21:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796016487; x=1796621287; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D1GdOwsN8xTjIppwPV5c6f7yow6xqrQ2f7lvehhfMZk=;
        b=qW/YNL32FYG2CLTGIkDf9+8fDgmZkjA5//1lfpmhsLKuWP+BQ7ccEy7g2icW3/u7Bs
         HB3axj/8F8F+Nmmcv1X8gOu4Hb1PHvlgS1CK9baAmQnIhg+VECHeY1duX4Ys+6QwSTdS
         jMAl0SdfK9dPw7aTGusQtoBkIhy//qEwvOnWfDjnHSvL6ikDKkPlpIGWQLw54u6gV4kf
         SKtxHprkcY66ovyE9C1VaTN5IvlFHCIQl1S1cLfU3VJcqCWE6QMXsvys336o3nQYvNaB
         AD5Z50GezjxV2WpK0k9bhibPvLm8Fe8LVz1D0+Symd6fbiKW3p9MLCsV1P6Seu0SbuVm
         iPPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796016487; x=1796621287;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D1GdOwsN8xTjIppwPV5c6f7yow6xqrQ2f7lvehhfMZk=;
        b=uEIIVTjp8MsBbWPu5hEDBJSXztJJz4PyedSnrM8P/NOFp9UB1Wf8WnxI8lmyNNMO4o
         Cy8Vwqxdv/ifG/98/dxxI5rZa9sOhaLiZ+NDWU62+EnGFUJidPeH5FMgAHPoW7NNIm76
         biWFgvkS/uG3NuZSDoIHUfPTc+vWJOBaBOMZV2l0A9LVawAbze8JfNaI3+LTDKmoDSWi
         82It2ryFdIORqkWXXUlALZTmP9pt43kMwwfJg3XBdusYVhkIGsx1MneuwgjEEVPrFqtt
         hbSxzpQd4EG9NPwQyyyxmOFAJk+adsS/CM4Eb3fXXjZrzIooZ8ggZcpXHjv5pJtvZV0b
         mypA==
X-Forwarded-Encrypted: i=1; AL+hErGVIj+ITHvaARniQQBYoOMMBTvfgH7e7rd5XxWiEZ//5VTRBfWhlVzIcSziLt88dSe3lDo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OGMNbJU1szKL/AUBgrcNh+LOxSoQDSz87p1BdFha++T/d19SK
	wwT7qICF4SELKUyA8XxMe/XfwpaxHV48tKhQ7nrTnPZMm9EYZuoOUcge
X-Gm-Gg: AZFdTZdY/EaYzXBwdVGUo/IF3GzCPVuFEOwQoFUIG74d6bA8r6OncfZumTM7I3eLCub
	14pxD+c8RL4+DTp9z8YHoVvkeNIYa0g8k29trmhBUkOsAjcB4GE9Lma9AC9VBhyHPI3B8ayDyPV
	7k0q+shD9YV+uQClmTTgYQWZyReNbK8/YKAGGsuXgPFQL0ovXa6MAwGtOhKHtt/QAjOtwLg9QlJ
	oeQatnualsP3dNZJLwwauO/cwWh9sbtSJDGkX6SCKFOg5J7U7BBGq4c/sXaJhCN40uK5LXt/k6M
	8Y8qR5umTqCRvYcSmHNvUbWJyCOWKwY9eIejfZtjmnInGB/KbdfMFfJazE79GkLCzcJzQpTBnIi
	CRExgPw7aVAEcj2tVB6LJ1UeXool8Z06JIVEj+5EFLCD8p+iDPGz53poX9f+Xd4CLoC2TxS3AF1
	1bKdZhkFnsfroAbimGJasEVtGdti4IFhMgIkvb0kGYrE4OC5qQ9RmixeAWRiEmxMqoU+8tYAaf1
	F6Auy0qHVVBMX/+Xq8zAhgXHg84VyyS2ULsGo+DCPNUlqdeX8pEfsmZBydrDMsi8vfPrXa6F41K
	mud7ev9/NI2YLV8kgv9tu8F5/GJasV0xAklfxBaZWa/TH7W2gVMHEyTO5fDaGdfmkPb7KN85BTC
	tvogVWgE0MXbFGxlZt2OHP7lXQzkQDOig9H0=
X-Received: by 2002:a17:90b:4e83:b0:3b3:ff70:4d06 with SMTP id 98e67ed59e1d1-3b41c9b324emr31183123a91.16.1796016486889;
        Sun, 29 Nov 2026 21:28:06 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b56bb13205sm7087888a91.14.2026.11.29.21.28.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 21:28:06 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 05:28:06 +0000
Message-Id: <DN8APJC61A66.1KO9ZDY5IPHWL@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Stanislav Fomichev" <sdf@fomichev.me>, "Willem
 de Bruijn" <willemb@google.com>, "Chris Mason" <mason@kernel.org>,
 <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf] bpf: Handle unset mac_header in
 bpf_skb_adjust_room() and bpf_skb_change_proto()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Hu Xinyao" <huxinyao@kylinsec.com.cn>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>
In-Reply-To: <7917559651CE563A+1796014802.205272-1-huxinyao@kylinsec.com.cn>
References: <7917559651CE563A+1796014802.205272-1-huxinyao@kylinsec.com.cn>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Nov 29, 2026 at 09:00 PM Hu Xinyao <huxinyao@kylinsec.com.cn> wrote:
> On L3 interfaces such as IFF_TUN and wireguard, ingress packets enter TC
> BPF programs with skb->mac_header unset (~0U) and skb->data at the
> network header.

No. Both drivers call skb_reset_mac_header() before the skb gets to tc:

  driver     where
  ---------  ------------------------------------------------
  tun        __virtio_net_hdr_to_skb(), from tun_get_user()
  wireguard  wg_reset_packet(), from wg_packet_rx_poll()

skb->data is at the network header at that point.
So skb_mac_header_len() returns 0 and both helpers work.

> Found during a GLM-5.4-assisted code audit and verified manually against
> mainline; compile-tested only (not triggered at runtime).

It cannot be triggered on tun or wireguard.
Pls don't send fixes for bugs that you didn't reproduce.

pw-bot: cr
