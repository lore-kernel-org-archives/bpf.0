Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650047;
	b=GYeG784btfV2DXxxRUFq8nIPYFKvhatCRVumqAQ8gKItoj7qTMM5mEdNkC3p7WeLg60q
	 KGfrPzGsvjwbguv+IPYis+mLQ8xGmP84mFzr0en6xlb/D9Hy8txKwwzrVPe21wefH3jj3
	 A5pqKL2wO35S7cjU7QwfPEZ+p+ysATgM5qnvikVdFACeNweUlhwqAcsHrk6jKEnkpe3YO
	 osOGXEjE9daWqiQ7XDsQ9udog4nubNys4jVxSukKlKpjOH9Xs8PWNHljNJafE+A1ML6K6
	 4z+p6kbSWfsv1ZYMRckvSwKmSeTt+v2QO+Mwussa8l0qLBW3HaGP74W2xZT25st515Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650047;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=XWVF3Q1ZAnqHafphna0tWoBLMA6iCB6+w3smPh78tBE=;
	b=BGSomzIZoanVifZ2DDE7c0gRHVSyRCbqY+20K2AnCH+FqzDrfWJwLmCSk6D7OBo59THz
	 PSVBQj0TIHZ6I2GIMgxbe1JmZY4St+nrdoxPl17Un6zJ1lP1CB37F6GOU1lGC+42MsmOz
	 rgkhR7itdc7l/zcCpjfZJy82DLKd2P2+7OMrFYKXdYK+oYu6joFEV4ts5I9y79zjpnxoP
	 vWGU/7MhR3rzKjukUIpE4x/OtHyaR63OsX6tU5V+TUi6R1DW9/HBSofnf7xjPv56JlV5J
	 ITm0myB7MgYcS4HR5f6D4M5sZtAgwXwJvbLLOp07ZKNzcaFj99YKF4DiW88kjJIC8rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+Zr1yqD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05904606A31D;
	Mon,  7 Dec 2026 13:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+Zr1yqD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 243F71F00A10;
	Mon,  7 Dec 2026 13:27:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650046;
	bh=XWVF3Q1ZAnqHafphna0tWoBLMA6iCB6+w3smPh78tBE=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=c+Zr1yqDboGofnr7scldWc3zSUqGMLlrMgrzjCFT3MHlHGOdrrgVXHwEb21OAdNoL
	 oSWrqxL25jPGjkqTpZ8s8EPRtev5jBZaov65Dd/IcRiE87tYsGvxCRNX9Jfa9s0ZRA
	 I8aCjVU8O4CnfGkFanJpjleRFu9I68V8ITGcKe973UhMZPFk9CO9N1GgzcixeSyu/V
	 MyxT/m5zdKUxNBvdVGD8zNSj/nf2x/70p7BYyHoWE8z9hu1P/VmYS35SZ1CTfRvdLQ
	 8NxLDXLViI59eEe7AkTgFFtYnht4tO9nPtxzcMULra5b0WqLmyBDd3yrgc/ULtuMn1
	 zVjOWKweXIp8g==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 49D84198003A;
	Mon,  7 Dec 2026 08:27:23 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 08:27:23 -0500
X-ME-Sender: <xms:N7QWazIZHEARbJfoiXtsuKCxR3eCYj68QPN7llEDyWqVRxPHGdJmUQ>
    <xme:N7QWax96QPzek4q0ZeqlUzIK7feoVADJjwOqF3nEZE52H2vH0wjPazKmpKONrKaEt
    Rurw5xFLFSzwAeHK09U1AEXKGmMEzBZ1K2r_xRcQBcvoiL6IJitJmg5>
X-ME-Proxy-Cause: dmFkZTGIK8qIBLBrrqYkbOVMsR+D33EEhXH9xPbW+XsvbcyCnw2Hv1tcNz3G3h7qcjExsf
    j9Sv/lu70b1oYO4EgpVLY7lCjXVcPcLYR6qQ8uBKOMOf+1RFe2obcsjpxqu9qAyyf3mdFk
    JXiSR+M5r484wFCCUMpe0s8uYH/xH6lrZMHbSpcO2NJZd61IDIO2y99R2P3tJigulV85/Q
    LLrFbz5eGHSE0HeoteOQnH9IhvsECn5ZfI0qrn0AdFBeDNvmxLVaqyu1+DshsdTojHnSx7
    TX7QxbMhoEWolRbMX8lODybn7R4jSMuSUrlF2uSTcUkkxsP1HiLNkzIkHUunJZmRQTeyYY
    pu1GEddfi/AFIGg0hM9pxYV0if2JANmEIx6plPezgFGHXi4OzfOI/E4BUEmqOwUoKh5iGv
    zNbASB1bfq78sxf5plClWvhWlde8Fjvea1OguB/8l3rQ+78xlx55gRhISWmT8A49y0cgnP
    d4FG6BWH+wOAuGcDPL3XY6j+skL1dlX5xRWCKDFmOt8Vo3t3ylJw8M4N/WdDfyMCw7ox6l
    8a2ZNUz3W0U4lLQqrc3T/8+Vf266erD5MtlgLg9kLsOs5/ptYPomUDznyP9wCdZ1rndt2F
    uIxoOCTA1rt+qJ0i3GtXTJSXxG3gy1xtQrBSn2Tqpvdw6FuleTsYOTjsufgQ
X-ME-Proxy: <xmx:O7QWa-mUog32VwSWm-8vk6f1uOyyx2aZclyIr_JBmvhNiqSAReKeZQ>
    <xmx:O7QWa_DGf4TZ11Rgrlhqq-l2d4u4swI88dNWfuyePkq5nNF-_zOKbA>
    <xmx:O7QWa2w1EbovMGrY2dIjIpL2E--qp8jHIfJ3XWmY8Q3HubLVdGhIDA>
    <xmx:O7QWazcaBtT2xf8aAE9Qo5JzwR83v20kIroQXTQlu-KcAGwwwHQX6Q>
    <xmx:O7QWa4x9lYN3VmFJYG8l5jkZzrZ6QNvf8BnnSBH6xT53uBqGBgKKuwOk>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id EAA84F80093; Mon,  7 Dec 2026 08:27:18 -0500 (EST)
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
Date: Mon, 07 Dec 2026 14:26:48 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Mukesh Pilaniya" <mpilaniy@redhat.com>,
 "Jason Gunthorpe" <jgg@nvidia.com>
Cc: "Philipp Rudo" <prudo@redhat.com>, "Pingfan Liu" <atlarge80@qq.com>,
 "Mark Rutland" <mark.rutland@arm.com>, "Alexei Starovoitov" <ast@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "John Fastabend" <john.fastabend@gmail.com>,
 "Andrii Nakryiko" <andrii@kernel.org>,
 "Martin KaFai Lau" <martin.lau@linux.dev>,
 "Eduard Zingerman" <eddyz87@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>,
 "Jeremy Linton" <jeremy.linton@arm.com>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>,
 "Simon Horman" <horms@kernel.org>, "Gerd Hoffmann" <kraxel@redhat.com>,
 "Vitaly Kuznetsov" <vkuznets@redhat.com>, "Viktor Malik" <vmalik@redhat.com>,
 "Jan Hendrik Farr" <kernel@jfarr.cc>, "Baoquan He" <baoquan.he@linux.dev>,
 "Andrew Morton" <akpm@linux-foundation.org>, kexec@lists.infradead.org,
 bpf@vger.kernel.org, systemd-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, "Dave Young" <ruirui.yang@linux.dev>
Message-Id: <2ff8cd2b-96a3-4dd9-97ac-ecfe958b6346@app.fastmail.com>
In-Reply-To: <f6b0a24c-d12b-4e3f-acf1-d49a6093cbeb@redhat.com>
References: <20260322014402.8815-1-piliu@redhat.com>
 <20261011201325.GA918242@nvidia.com>
 <722bd9d8-5620-498a-a6c2-d9a1f498e0b7@app.fastmail.com>
 <20261020194719.4fbd4e4a@rotkaeppchen> <20261020183609.GI3008132@nvidia.com>
 <C1A88CB3-C096-4E01-8EE4-1403C26EAC04@redhat.com>
 <f6b0a24c-d12b-4e3f-acf1-d49a6093cbeb@redhat.com>
Subject: Re: [PATCHv7 00/13] kexec: Use BPF lskel to enable kexec to load PE format
 boot image
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable



On Fri, 4 Dec 2026, at 13:35, Mukesh Pilaniya wrote:
> On 04/12/26 4:27 pm, MUKESH KUMAR PILANIYA wrote:
>> Hi Ard,
>> Hi Jason,
>>=20
>> I've been testing and extending your efiloader-kexec branch
>> (https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git/log/?=
h=3Defiloader-kexec)
>> and I'm preparing crash/kdump support on top of it. Here's where thin=
gs stand
>> in case it=E2=80=99s useful.
>>=20
>> Your branch's base had drifted behind mainline, so I rebased my local
>> copy of your commits onto current origin/master (3f963696da44). The t=
hree
>> efi:/efi-libstub prep commits that have since merged dropped out on t=
heir
>> own; the remaining six applied with zero conflicts.
>>=20
>> With that in place, I built the branch unmodified (rustc 1.99) and
>> confirmed all four PE formats load via kexec_file_load(): bare Image,
>> zboot, UKI, and UKI-with-zboot-inside. Each one ran its real EFI stub=
 and
>> suspended at ExitBootServices(), as expected.
>>=20

Thanks for testing! These are very useful data points, much appreciated.

My local branch has already progressed quite a bit: it removes the page =
size
restriction and some other limitations. It also permits the EFI loader t=
o be
built as a module, so that it can be removed after the kexec-load (the e=
xec
step does not rely on any of it). It also accepts CPIO archives serving =
as
the ESP (with the bootable image at EFI/BOOT/BOOTAA64.EFI as usual) so t=
hat
UKIs can find sidecars and other associated files

Another thing I intend to implement is kpkeys support, so that the memory
that the EFI runtime can write to is limited to the allocation set aside
for it. That should address some of the robustness/hardening concerns,
although the [signed] payload does still run at the kernel's privilege l=
evel.

In any case, this needs discussion with and buy-in from a wider audience:
distro folks, systemd folks, DRTM folks, etc etc. I personally think this
is the way to go for various reasons, but I don't know whether the arm64
maintainers share my enthousiasm.



