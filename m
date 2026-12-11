Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978936;
	b=qKDpE2x92YR5qgNk0ZBbTupAtrMhGogVjGtU76BfLWtK1E6HYzCN+UVTw756/NO0n1yJ
	 JS+FRYNQljfAUQRfqpS//5AWhEt8hmxU7mjZaY6V8FemJUsu8bEXpucMlZS4fKbFfqEC+
	 me/N+Fqxc8gA9p0h/LJZ4soo8MtNlCwjL9BCiHTZb2w7FeAPiOZUPtdQmXa2pW4ODOOMi
	 VZa2MjIt/6zAd8KLJLOfTNxNwoEtT/MoIewRVEDjnsy9gX7xTmCzwa139qaKRrNayXONQ
	 NujUP4q0NFXb5bdz0VK/pEK7jRTL8zmsTuLtovMpxm+aVuyuyXo4JcXstEZsJgwSJag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978936;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=WgR2GtYs56vvra2wKzzMqjIfDzz5Sb7acZl4I5nFapE=;
	b=Qu1XhaWZSKZNkfm4nTmC7XSvAEd1agzt6ykuHI9qK6fSPETiQ62jjeVH+I96CdWCJ86V
	 VaPCra9ZC3V1gKdROycYSyFl6+WidxlHlHsSlScMVzsFhwdxo3cBk+ObxBCHdkLWIhZQu
	 syf1HFXHB1CF7spucJahsAkfR+oRR7Jvl/Ioh6DvxV9mVrV760sF71QN2itc/A8U52b4j
	 Issgmf0rGYXtH8LtlkkUo5+lF7Xsiy+4XOoJhjXmgffnqhHdXp4R9ct+ib3dYe1pPRPtX
	 1YaHS2z0mhPmZ84jigNtd23axeXZmShyrNK6egxzIehzdX2snexX0Ma4tnJaCIUGdkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=UGDMsuC5;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=Rb3Eip5W;
	arc=none smtp.remote-ip=23.251.234.1
Received: from e234-1.smtp-out.ap-northeast-1.amazonses.com (e234-1.smtp-out.ap-northeast-1.amazonses.com [23.251.234.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B89606A68A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 08:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28B89606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=UGDMsuC5;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=Rb3Eip5W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796978935;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=WgR2GtYs56vvra2wKzzMqjIfDzz5Sb7acZl4I5nFapE=;
	b=UGDMsuC5Zd37YxeVATX1TXfMUVNESJi5vQrEAiTMFJpHqFptTKF+3Hwyqs9qEW51
	lhqELFPeYC+aIvSkPg/R7qRJrKrVdg/NlrrhSFfL6iVf3ToBY86fa3AhOIxM7kuPJOJ
	ygyl1NovFFeuvhrnPzBieaxmuldzt4TCtZa/mmXoauQsKdo4QebjRiyA0zAmjQ0lqkc
	7UanUE8nhaggpvzZeqm9RY/giUbkS0nvr9WWv9+LUt1Gy/90h2PjtNweKKQhQPlOhcO
	1RKTNxkHSKOzauhJSOikRmwYA1BKh0cySjf76Vp5ryqTazF6kv8U3thnfIPowAAOZeo
	9S3AmsGxJg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796978935;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=WgR2GtYs56vvra2wKzzMqjIfDzz5Sb7acZl4I5nFapE=;
	b=Rb3Eip5WGSR5oGocBZTzdqFcwvrWitM9EdLAMqGwsTbMoBf6CSJQISUivdFi9l0+
	ApetETDEyZtguOm5TTPs1mmmriVPTaZmgXrPL8v8b3Pm8s6ZrA72XVqaHD1k0x1VWp1
	shAfzW2+oFTkzQoPCuCo+yFbPec3cCJWWwkGICBI=
From: Customer Care <care@chinamailservice.com>
To: bpf@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8B=E2=80=8C?=
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a2644a84c7-570ba963-4bc7-49e6-bc49-9cffbe43cb47-000000@ap-northeast-1.amazonses.com>
Date: Fri, 11 Dec 2026 08:48:54 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.11-23.251.234.1

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-account-notice-4daf.s3.us-east-2.amazonaws.com/account/su=
spension.html
=E2=80=8B=E2=80=8C
