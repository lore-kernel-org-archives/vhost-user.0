Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.212.243.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453773;
	b=NjTkblndHpSYJ9aEj37RShNEiqnwmHoidSOo2K/bX0mTJyGlpqtba5TQRwZcqcxu4/hZ
	 WqT/DMC7cCIi+ghuWlZM4NvvKpP2Ey4SKB96FX9ozywQI0pTdpj82AAfi4N/KnrtQfHnx
	 mpMIsyAECix8VwqA+NCD3eoL3CINVEGgQ2/7HLEPzbZK5l6roXV/w36dN3w26hr9UPDEv
	 ohWivUiXSxY0Wg1Lv5vNAMekQEjUQYhPN1m48J+tz90ueFmy8hVrBKHNYVY97quptTYAn
	 VbqXYHGYVvgjC2pcbJoidpA7bOeeF6iXxJhWvs0c7LEjmUnLgw67GICWlujZBdabU5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453773;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=tzpL4jecfss7r+ct+lgsQ2kV3eXvZ10I6W+aB8bmkaA=;
	b=jsi7wXpQ2PFEkCJI2VxWgW3yjK9HqtSBmSiM00JkTN0YgZQQsdlmRytbcVZAe39uoBg8
	 O31PaZXjgpTQu42FEV63nQDnMftUdaX5CneSjemYpHnQCUqBNatduNUrQkXXbwLFo07rr
	 hWU9gmGAYOout6AJrboHBXZ2BeZ/KMOpe0nWd9U1NkaI2R3VTliNiEADbMKaj1UAS9rsg
	 iUUS8mTD2E0CqA+hUBWc/w4dIh1mK8lMw2+Djs2CD0bZDDs9xisUqTrdoXlgznx2e7xlZ
	 9PwTTQSnPfb4rJS3ijwXJI5VxkVt76nNpW/v9CTDL8lfStRchR8xKNn4JJ7DhSAasgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rsg.ci.i.u-tokyo.ac.jp;
	spf=pass smtp.mailfrom=rsg.ci.i.u-tokyo.ac.jp;
	dkim=pass header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=MPVantLI;
	arc=none smtp.remote-ip=49.212.243.89
Received: from www3579.sakura.ne.jp (www3579.sakura.ne.jp [49.212.243.89])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF931606A31F
	for <vhost-user@lists.linux.dev>; Mon, 28 Dec 2026 10:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF931606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rsg.ci.i.u-tokyo.ac.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsg.ci.i.u-tokyo.ac.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=MPVantLI
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
	(authenticated bits=0)
	by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6BSATKqD007317
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
	Mon, 28 Dec 2026 19:29:20 +0900 (JST)
	(envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=tzpL4jecfss7r+ct+lgsQ2kV3eXvZ10I6W+aB8bmkaA=;
        c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
        h=From:Message-ID:To:Subject:Date;
        s=rs20250326; t=1798453760; v=1;
        b=MPVantLI1ZHbE9QBwjFLg+PtHl2mkDcWXt1PfnyplYlvDZIqxN6vDMYSdJL19BeU
         qKFUjDyo/HRn9QTYs7+blPxr30Td8RPypiLzRmqzqm4t97MBuqss1h7WXxGK0tCR
         UrnDJtDQRybQuvol0y+M/zarSn9N43uOnqyT346ATWOmJB0K9S3n7265ha9mG6dS
         gqiw5p+UTX7VhuzIaS99jN4gqFgsPfrSsYSXiJJSB5QVqE2WUP5AU79zf2beIpqO
         G+JDrP5etFkSs5ftQdGvYII45Hl9l2sxDHrp+E7JkrGasihKFokjVfpc+2jtewyM
         Y1SEVfjJ26F4OfY+5b4IpQ==
Message-ID: <12a12bc4-7b5f-4d8d-b0a2-5d0019562de5@rsg.ci.i.u-tokyo.ac.jp>
Date: Mon, 28 Dec 2026 19:29:20 +0900
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 12/22] docs/interop/vhost-user-gpu: document replies
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
        qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>,
        Stefano Garzarella <sgarzare@redhat.com>,
        Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
        vhost-user@lists.linux.dev
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
 <20261210-issue-4848-v8-12-a95201970bb0@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261210-issue-4848-v8-12-a95201970bb0@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 2026/12/10 21:59, Marc-André Lureau wrote:
> The protocol does not say that a request with a reply payload must
> always get a reply. QEMU did not reply to GET_EDID with an invalid
> scanout id, and the back-end, waiting for it, stalled its control
> queue.
> 
> Require a reply to every such request, in request order, and report
> errors in the reply payload, using the virtio-gpu response header type
> where there is one.

vhost_user_gpu_chr_read() omits replies for undersized GET_EDID and
DMABUF_UPDATE messages, though that may be worth treating as a bug.

> 
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>

Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>

Regards,
Akihiko Odaki

> ---
>   docs/interop/vhost-user-gpu.rst | 13 +++++++++++++
>   1 file changed, 13 insertions(+)
> 
> diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
> index 0c9aafb1b46e..ef8d1c004e1e 100644
> --- a/docs/interop/vhost-user-gpu.rst
> +++ b/docs/interop/vhost-user-gpu.rst
> @@ -205,6 +205,19 @@ requests sent before the stop may still arrive after it. The back-end
>   must consume and discard them, so they are not taken for the replies to
>   later requests.
>   
> +Replies
> +-------
> +
> +The front-end must reply to every request that has a reply payload,
> +even when the request is invalid, since the back-end may wait for it.
> +The reply has the same request type, the reply flag set, and the reply
> +payload documented for the request. Replies are sent in the order of
> +the requests.
> +
> +Errors are reported in the reply payload when it allows it. For a
> +virtio-gpu response structure, the ``type`` field of its header is set
> +to one of the ``VIRTIO_GPU_RESP_ERR_*`` values.
> +
>   Message types
>   -------------
>   
> 

